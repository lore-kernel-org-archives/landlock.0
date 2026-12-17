Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498384;
	b=jdWOtvSZPJrziGYrYT7R+0SaixfK1FOrp8OUbldrJdkBKaqU7h/amRy41WSJKz4yC3Ss
	 Dmywq9KrgO4O7vBaPHCQYevvvPLTQlAqiqDgjEuIDeotY0U3/bU0pieNQ7UHIql7Y/gI2
	 s2O6WnCxw9Ka6yP17V9P5v4NYgcY7B8gNL8aC52OBApPlitozByTmWBCuDO532ilxoImt
	 ZR7pcSXX0M7SO3xjBzADejNva0FnTM18UCrSdwQM95WjN6M/2cfqU5ZftCirJNBS3RMsB
	 yzDP5TdtUsMhahXMmnNEkDmvcZdR8MSFzGjLA6nzbMdM587nyGoqr8KrPEegdf2aQJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=EZr7kBbZemteb4FwAxUKYah2Msf+Hf2cvfRUBfadX64=;
	b=soazFAMBkOFuqGjNmcU4Ozv1sHCGt+AwWQLi3CrNa+9SpEdgUMEa6lkkNZUhnKAHujDg
	 UkjuOKxovtoKPoK01V3uW3KLYGWCNvUs+eXcOBSOk67SDVG21YPtAKZeL0XAddZYZDaX5
	 0p+iHKryJMA18qqCiwrnEvRPlLB9BdIBuKzJEfVA8Zl04nrR4lwn5nbE0TBaSoQDIiRFA
	 HBhr3yFLjt2aJ1BDfLEnpcUYZqM21eiatGhFuKlZtkG/08VM0t3BnZHmksJ+rLyqYTAqE
	 ArnnyfT9hCg5xBXBlXjiBUMlea6/NDGLceBhEdPNiWF4nrw8DvLrBvL0cPesXK8t4hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oOmu9RIX;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA65D606A32C
	for <landlock@lists.linux.dev>; Thu, 17 Dec 2026 09:06:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA65D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oOmu9RIX
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so5355705e9.1
        for <landlock@lists.linux.dev>; Thu, 17 Dec 2026 01:06:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498381; x=1798103181; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EZr7kBbZemteb4FwAxUKYah2Msf+Hf2cvfRUBfadX64=;
        b=oOmu9RIXMUplBiy7b/ZtuwFttD4veys3hdeW0qi6aAq+4qqTo5/oIOeb8URANSJTh7
         kTy+SeaMiYCdL8FQ5+rpSyyyZLOCmi761iTfRMdLVx98jA4RzkWHRfuF4/xyXcSZ0z6v
         jztNR0G2LhUUgvd5C5TMeiiUrOmn2OGA4bNCZYDvBxLhY8OHw4XHhxSlAav52IrVQ+IN
         vkukbxNfue75wnyHtv8ZpUqNdg8GPDjtvUOndEpBeKeYnw5Vmg+tTa4ws8SWexyjHot/
         wPbB7B03CRMa4xgv0NJL4hQjN0TAm3L7CX5uqvZ1U4QceYqlOr3PvxNkDhDlJThUCe4O
         L7iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498381; x=1798103181;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EZr7kBbZemteb4FwAxUKYah2Msf+Hf2cvfRUBfadX64=;
        b=2C2aaVhC8eWqWBIw0VragYOnuiWv8m/W5oBhPxzc1Wzfh6TiRWO16YEEfZDTZiNq5y
         LL6uCPec/Kxb8E98Zm1Xl5RvZWbMMF5M55FJM5QOQT1Z+hBQn13r1Q5E8h/a1lOCMJQi
         4d/Lhjwptwb4vm7a/aFmnDHfhpxGlNlJcIY9Bsi6+L0g8nagwOUvNAu7jhqH0Fz9HK+O
         73k5FvJJT4VbdLz1SFNT+4hzNqyRhHKeevLZl6rjhy/R85aSX7LHcnGaz9KrTxXp4q/W
         29db/8IQKqLAhYh0G5/fVNqTLGI4S+d3CrfdNhnnjnGY3dkDWj9gtY9JYy249FyHq6vl
         pbQA==
X-Forwarded-Encrypted: i=1; AL+hErHqsfzrA+rOi7+oN6Cxy2rjwcdpo9uG4TyLGrXhEoOCwpk39SVlQpGjSj+ttKYLJ0u3X0kg2i3Plg==@lists.linux.dev
X-Gm-Message-State: AB4q+uE8kgUJuXa0piDHuYWhHbplYraOPnYH76CcnFQ0dDno2AlfC7nX
	SdxfRUYkm2lWK3z+vlTYjOzKzDFIY4QrxC94cb1bQvlIGnqfU5a8H8q0
X-Gm-Gg: AZFdTZdjPWOxfnGPPXyi62OfNbRlWEj/+orNiY4yI5U25dIiNzPieVDGiURuiK7WR0j
	s1flodSZahAAY38VWM5eqws4gDfBFnysHHju0bN3yTmJL1in+HdxE0lzojJT4FgHDppbxoQ47f7
	VIbO4W85uyz3Tk3He2x/zStiofJ3ZI8J5bea7NU+XRSixL3/4Rgnx6Ssu3mcC28ETqidhIeBMqL
	kIYLmCXrxTyoo8g19WatiCOrN7T2AXRKWbxrsrDSPPz+9lxmQ9hskZnRGhX93Ify6BEi3JpLSXw
	5cQN8SFc1TdzCRIJ3jefW42LJyxRWG112qiGir2owJp3+WMOz5tZjtmQ8pRxrONJ4Avih27aykJ
	NgRWju2zeTZUIMq13fnKRD0MFSeim+fwXQv56eaud43IhXkfDPwncxiRiONnDuSjWBFndRBQfxF
	zPPjudLH4eekbqyPky6Ib0Oa5N+1Wy47nU7RtBKDgp3nJrX5qNn3uPK3pHkUZ+SthrJ9RlAUbnA
	tJxJqEBIvCj9JlGb4un4snfK22N/dPPwsV1AFxaY4spKOLEiLkxXsecliNwJ59mO8UY3Jln+AlW
	YSarsVyKvvcBPawyjtjKM9vKlhud80GTWvZawn8jN5B7GVNzm3Rwcpmt2m1OScpJl9165gV2OFE
	=
X-Received: by 2002:a05:600c:4f51:b0:4bc:1ec2:10a5 with SMTP id 5b1f17b1804b1-4bd9e0da912mr21194305e9.27.1797498380091;
        Thu, 17 Dec 2026 01:06:20 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd999d621csm37776835e9.2.2026.12.17.01.06.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:06:19 -0800 (PST)
Date: Thu, 17 Dec 2026 10:06:17 +0100
From: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack3000@gmail.com>
To: =?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>
Cc: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>, Tingmao Wang <m@maowtm.org>,
	landlock@lists.linux.dev, linux-doc@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: Re: [PATCH] landlock: Recommend the Rust and Go userspace libraries
Message-ID: <20261217.cafd1ca0d8db@gnoack.org>
References: <20261216194442.413875-1-mic@digikod.net>
X-Mailing-List: landlock@lists.linux.dev
List-Id: <landlock.lists.linux.dev>
List-Post: <mailto:landlock@lists.linux.dev>
List-Help: <mailto:landlock+help@lists.linux.dev>
List-Subscribe: <mailto:landlock+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:landlock+unsubscribe@lists.linux.dev>
List-Owner: <mailto:landlock+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261216194442.413875-1-mic@digikod.net>

On Wed, Dec 16, 2026 at 08:44:36PM +0100, Mickaël Salaün wrote:
> A survey of open-source Go projects using Landlock found increasing use
> of direct system calls [1]. Recommend the maintained Rust and Go
> libraries up front so readers can reuse tested ABI compatibility
> handling rather than implement it themselves.
> 
> Move the best-effort rationale to the compatibility section so it
> applies equally to readers using a library or the system calls. Explain
> when to use strict enforcement without changing the C example.
> 
> Title the page "Sandboxing guide" to distinguish it from the security
> design page, and retain the old anchor for existing links.
> 
> Link: https://blog.gnoack.org/post/go-landlock-stats-2026 [1]
> Cc: Günther Noack <gnoack@google.com>
> Signed-off-by: Mickaël Salaün <mic@digikod.net>
> ---
>  Documentation/userspace-api/landlock.rst | 39 ++++++++++++++++--------
>  1 file changed, 26 insertions(+), 13 deletions(-)
> 
> diff --git a/Documentation/userspace-api/landlock.rst b/Documentation/userspace-api/landlock.rst
> index 6931bb64c43c..6fd474575da2 100644
> --- a/Documentation/userspace-api/landlock.rst
> +++ b/Documentation/userspace-api/landlock.rst
> @@ -3,9 +3,11 @@
>  .. Copyright © 2019-2020 ANSSI
>  .. Copyright © 2021-2022 Microsoft Corporation
>  
> -=====================================
> -Landlock: unprivileged access control
> -=====================================
> +.. _landlock-unprivileged-access-control:
> +
> +==========================
> +Landlock: Sandboxing guide
> +==========================
>  
>  :Author: Mickaël Salaün
>  :Date: December 2026
> @@ -26,6 +28,19 @@ Developers can also easily check for Landlock support with a
>  If Landlock is not currently supported, we need to
>  :ref:`configure the kernel appropriately <kernel_support>`.
>  
> +Landlock libraries
> +==================
> +
> +When using Landlock from Rust or Go, we strongly recommend the `Landlock
> +crate <https://crates.io/crates/landlock>`_ or the `Go Landlock package
> +<https://pkg.go.dev/github.com/landlock-lsm/go-landlock/landlock>`_ rather
> +than calling the system calls directly.  The Landlock team maintains these
> +libraries and tests them across kernel versions.  They simplify sandbox setup
> +and help it work across kernels that support different Landlock features.
> +
> +See the library documentation for examples.  For guidance on handling
> +differences between kernel versions, see `Backward and forward compatibility`_.
> +
>  Landlock rules
>  ==============
>  
> @@ -101,13 +116,8 @@ to be explicit about the denied-by-default access rights.
>              LANDLOCK_PERMISSION_CAPABILITY_USE,
>      };
>  
> -Because we may not know which kernel version an application will be executed
> -on, it is safer to follow a best-effort security approach.  Indeed, we
> -should try to protect users as much as possible whatever the kernel they are
> -using.
> -
>  To be compatible with older Linux versions, we detect the available Landlock ABI
> -version, and only use the available subset of access rights:
> +version and filter out unsupported ruleset features:
>  
>  .. code-block:: c
>  
> @@ -738,12 +748,15 @@ handled access rights explicit enables the kernel and user space to have a clear
>  contract with each other.  This is required to make sure sandboxing will not
>  get stricter with a system update, which could break applications.
>  
> +Because we may not know which kernel version an application will be executed
> +on, it is safer to follow a best-effort security approach.  Indeed, we
> +should try to protect users as much as possible whatever the kernel they are
> +using.  Use strict enforcement only when specific restrictions must be in place
> +before proceeding.
> +
>  Developers can subscribe to the `Landlock mailing list
>  <https://subspace.kernel.org/lists.linux.dev.html>`_ to knowingly update and
> -test their applications with the latest available features.  In the interest of
> -users, and because they may use different kernel versions, it is strongly
> -encouraged to follow a best-effort security approach by checking the Landlock
> -ABI version at runtime and only enforcing the supported features.
> +test their applications with the latest available features.
>  
>  .. _landlock_abi_versions:
>  
> 
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> prerequisite-patch-id: d2d03f753f07b39bd6004c072bb7d4c0a1b3df66
> prerequisite-patch-id: e42e8100c4c24e7bef66829d060a9fe06692fa08
> -- 
> 2.56.1
> 

Thank you Mickaël for the documentation update!

Reviewed-by: Günther Noack <gnoack3000@gmail.com>

I wholeheartedly support this!

<aside>

Regarding the motivation:

For reference, the background to this change is that we observed that
the number of people using raw syscalls has gone up dramatically,
quite clearly due to vibe coding.  I've done this analysis for the Go
library, which shows the numbers quite impressively:

Measuring the number of Landlock users in the Go language on Github,
as a proxy, broken down by users of the official Go-Landlock library,
the competing Hashicorp-Go-Landlock library, and raw syscalls:

             official    | hashicorp  |  raw
             go-landlock | library    |  syscalls
---------------------------------------------------
2025-12-30 |          40 |         14 |         6 |
2026-12-16 |         231 |         16 |       367 |

TL;DR: Multiple new Landlock users every day (even though I'm only
looking at Go and only at Github), and pace still speeding up.  **Out
of three new projects, two use raw syscalls!!**

Pretty graphs are at
https://blog.gnoack.org/download/go-landlock-stats.html

(Remark on the side, it is likely a fallacy to discount these projects
as irrelevant throw-away projects; filtering by "many Github stars" as
a proxy on this dashboard, there is still a substantial number of
projects in the "raw syscall" style.)

While it is in principle legitimate to use raw syscalls, it is also
error prone due to reasons like

* Concurrency model not mapping 1:1 to OS threads (in Go)
  and Landlock not supporting TSYNC up until recently.
* AI agents using Landlock at *old* ABI versions because models do it
  from memory sometimes without looking up documentation.  (Resulting
  in less protection than they could use)
* AI agents overindex on the Linux version that they happen to run on,
  while the Go-Landlock library is tested against the full matrix of
  kernel versions and handles the backwards compatibility aspect if
  users ask for it.

</aside>

I am hoping that with this change, this trend is mitigated a bit, once
upcoming AI models ingest the new kernel documentation.  We will see
in the following months...

–Günther
