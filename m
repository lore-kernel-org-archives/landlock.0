Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500495;
	b=CCyX3NmBsKJ+h1Fnu58x6FMG0gCQDOkQ0MVSb04gmGL5r3cWDP3CxxVZQm0U11oUY1UL
	 KKkkG1ZtYE6FbVPP0a+g7dBKfKzdwa+0Py/EPgaYUy+lVKBPBP2iZ3yIRdLsVMySQawGO
	 TzpA/2dhPg77HVHunIq5DKAEuDC/ZcSyWGE3t1XeftXkQCzBIfNLOUrGLsbF+j6wRpsJZ
	 UpGkyIfd4Z+J9TT4+x6qI8EkFwm/mzJM9giila5vKg4ffdCaZc1Ha2xRHMeqi2yUIeM5t
	 lW/Pvpk5+aNjvSggUQ7mcgU0d7IK8OoORgWI5ADxfUxZmoP43PkiR+ga9eZ/IYhdU7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=YAS0EZc2GFLr4ZTTiM/c/d6WGiYuNWv9FSL+ezdy8S8=;
	b=lbXi7enqe3GFXjO0GX+rILwJ1m6gw+EdLjqxNj4EEIDRiXwQB6PAE0Cd0kq01QAhulZI
	 Z+CwmHZvrliTnIvyCIIXBU+DEj95Ns1DUcKJ1VrF6GWVpIpSMCfFlNEv7evt1OCil8PGO
	 2jOIwKjeJwSC7OEUbl4/QB+7/NvbQ3t+CzP8OM3kTdzhOZs+0oHcYwfWyarMd7zbsQxCl
	 YScSebEtjvH/995BJCafRsZ5pF3vgoE4z5Ez7BF7F/enf+Jq70rvzpEPstHLSigCjtGhy
	 hXE5v/pU4jL3757ONf+yYUh6KeNFwMBS5kZ26sHM5wWlWMNwPrueaKtNlFBLEgcycLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cnbx0ieG;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC5C606A329
	for <landlock@lists.linux.dev>; Thu, 17 Dec 2026 09:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC5C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cnbx0ieG
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso4948465e9.0
        for <landlock@lists.linux.dev>; Thu, 17 Dec 2026 01:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500493; x=1798105293; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YAS0EZc2GFLr4ZTTiM/c/d6WGiYuNWv9FSL+ezdy8S8=;
        b=Cnbx0ieG2oc31zMtfMz2EudeWkXBC+uOV39+0h5x/UZlTCkHDNCQ/yymTaEati/urT
         46UgESNnX03MIMyD2ezRZSDi/hjJpKlhzjuFtzyTQd/TkOOxVnyfjDk5BHjh9YRJlh2i
         N1UxUy5mtcB1ANE1Pm/rlUH1bB6GqPDdHK+g5bBhNAqStPqDou6q4VvAMSYz/Mt4Yhj3
         azBhKYIcm2zsWIfBeB9t4Ee2+B5I/kE9nKpQPaQPcIK6wn6lPcjWYLw+IfN00/DGEcRd
         NuJAK2AyMvcdeHrhB39Avqf8Kzg4rzAOTADIhBtV+mDc9kak++2TPJF405iAz2kgnZAo
         ln+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500493; x=1798105293;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YAS0EZc2GFLr4ZTTiM/c/d6WGiYuNWv9FSL+ezdy8S8=;
        b=bK1imskOrYQwUx9nYTCrEA8/ld0rUYxfeP0fU72b1rSUT+9uK6N47bnH+zo05SOfDE
         H/J7xFvUzQmHbV0MnX6ONg1RK69gn7dblQPjxGz4fH7x+fT2QTpTJbw5Hb2QCfEFIdDo
         mJt1IfnMTKM8ZgAAF4c9nJOfqxtNZm7xx8gQ589WjnTwF2yiMGVc0dWuftPBjV2R5wEI
         7XIz/Dut5tigFlXlh4Rjil8wxy/ZnMthVwY3Jyx0Y1M2CIszh6/qEpdGMGuz1hqJ+qoT
         wp/a6HXjR834jPUagnlnuLEtDGsCA7M/KzbhazSZYb8ZU3KhrWlpFQ3vYbX4HJF6wL7M
         cPMA==
X-Forwarded-Encrypted: i=1; AL+hErHf/GmevTVtU/IB+cGnbZCxm1+9boWaULLQN2FDASsMy3gzFUo1LZML1hBfBvlSmqvhag2ieSTcTg==@lists.linux.dev
X-Gm-Message-State: AB4q+uF5Q2iGEH4Pp+41A3PjBhb2D0X+atS3wSC2tXcZ/fHodpT9JX27
	L1aGNWWawImdw/4XlQwLiDPiwmR+HN8CWEeP51F1BoBMCIuYPVnIq0zH
X-Gm-Gg: AZFdTZcJTQ1mVFneLj38L6JOslIxdV8KTdjBWIqkxKaNEJQYFWjSH87/rxYRNhdMPey
	54eBpP5OLapNQFoMzWsWxX4tUZmIvF6qriSJV5V18mpUCb33epuVy7LBcJyk32IdoAwKcXr96Sn
	cs1ZhJ8D7XjUq+qdHseiDpf8mtFItBeE86EVDY6c5sU8/+lPS7Bn9VkLdPAp2YBEOSHGd0JSlfA
	I/6nXiyvCI1UZMY74MUOrteNN+1OtlW3MTd9tnZ3PMRk0Bk6z7J++WnuZlCItFky5vsxrSY3Y7w
	eFMbQomVNi3a552JRRdEWMCuABEQy8Heix9nu2hkEVnwptD0pcC0vbJHSi0Dx+Ak+MP4mAak5Aw
	UX5vMIDu5ifkExZ8Vkh7V5D/+A/KFsGQxlHI8Ux3rRCDDUaNCp9hYSiGw5QwVsaSK7HmgO3ZoH+
	BJAUz7aBwoydZyASKSFrTjzByJ0BpVgDq/SYdPDl4sJOHIDw20tWKb3q1pJcvY9Rb9bmaEFLC2o
	sUedA5K4BXYNhh0VZR4kjg9HaA5q6krdnH5HTcM2uf/c0h1NrY/gzS6kFbhRQfN92WYK3NWpmoa
	+Qgl4itYXMhf/Pd5PCHvFLkTovDxmtNpg11KW4PJTxDgC7JmLtPM3dHtB9nw0nra+GeNhmXVW3A
	=
X-Received: by 2002:a05:600c:4e12:b0:4a5:75d2:c104 with SMTP id 5b1f17b1804b1-4bd9e0ce497mr22049435e9.22.1797500492863;
        Thu, 17 Dec 2026 01:41:32 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm101245475e9.3.2026.12.17.01.41.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:41:32 -0800 (PST)
Date: Thu, 17 Dec 2026 10:41:17 +0100
From: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack3000@gmail.com>
To: =?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>
Cc: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Bryam Vargas <hexlabsecurity@proton.me>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jann Horn <jannh@google.com>, Jens Axboe <axboe@kernel.dk>,
	Jonathan Corbet <corbet@lwn.net>,
	Justin Suess <utilityemal77@gmail.com>, Kees Cook <kees@kernel.org>,
	Konstantin Meskhidze <konstantin.meskhidze@huawei.com>,
	Leon Romanovsky <leon@kernel.org>,
	Matthieu Buffet <matthieu@buffet.re>,
	Mikhail Ivanov <ivanov.mikhail1@huawei-partners.com>,
	Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>,
	Paul Moore <paul@paul-moore.com>,
	Shuah Khan <skhan@linuxfoundation.org>, Tingmao Wang <m@maowtm.org>,
	Ubisectech Sirius <bugreport@ubisectech.com>,
	Willy Tarreau <w@1wt.eu>, landlock@lists.linux.dev,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: Re: [PATCH v4 1/2] landlock: Document the risks of sharing io_uring
 rings
Message-ID: <20261217.795123beb30f@gnoack.org>
References: <20261216104457.377718-1-mic@digikod.net>
 <20261216104457.377718-2-mic@digikod.net>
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
In-Reply-To: <20261216104457.377718-2-mic@digikod.net>

On Wed, Dec 16, 2026 at 11:44:54AM +0100, Mickaël Salaün wrote:
> Sharing an io_uring can expose saved credentials to other submitters
> without changing their Landlock domains.  Warn sandbox authors about
> sharing submission access and explain when to enforce policy so it is
> reflected in credentials saved by personality registration or SQPOLL
> setup.
> 
> Document the warning next to file descriptor rights to distinguish
> sharing submission access from passing an already-open file.  Use a
> file-open example to show how a selected personality can deliberately
> delegate authority under its saved Landlock domain.  Warn about
> thread-only enforcement at the setup example, since that concern is not
> specific to io_uring.
> 
> This follows up on Günther's standalone documentation patch [1] and the
> discussion of delegation [2].
> 
> Cc: Günther Noack <gnoack@google.com>
> Link: https://patch.msgid.link/20260728084509.218288-1-gnoack@google.com [1]
> Link: https://patch.msgid.link/20260617.aeNg7Aeseez4@digikod.net [2]
> Signed-off-by: Mickaël Salaün <mic@digikod.net>
> ---
> 
> Changes since v3:
> https://patch.msgid.link/20261207202349.2805999-2-mic@digikod.net
> - Clarify that the sharing warning concerns who can submit to the ring,
>   and describe personalities and SQPOLL setup credentials separately.
> - Warn about leaving sibling threads outside the policy in the ruleset
>   enforcement example, not in the io_uring subsection.
> 
> Changes since v2:
> https://patch.msgid.link/20261207171850.2666336-2-mic@digikod.net
> - Warn that sharing submission access can delegate authority through
>   registered personalities or SQPOLL setup credentials.
> - Explain when to enforce the policy for both credential sources.
> 
> Changes since the standalone io_uring patch:
> - Narrow the credential discussion to explicit personality selection for
>   a delegated file open and explain why registration order matters.
> - Place the subsection after "Rights associated with file descriptors"
>   rather than under "Current limitations".
> ---
>  Documentation/userspace-api/landlock.rst | 43 +++++++++++++++++++++---
>  1 file changed, 38 insertions(+), 5 deletions(-)
> 
> diff --git a/Documentation/userspace-api/landlock.rst b/Documentation/userspace-api/landlock.rst
> index 7cc5fde48262..9afac00fdabe 100644
> --- a/Documentation/userspace-api/landlock.rst
> +++ b/Documentation/userspace-api/landlock.rst
> @@ -8,7 +8,7 @@ Landlock: unprivileged access control
>  =====================================
>  
>  :Author: Mickaël Salaün
> -:Date: November 2026
> +:Date: December 2026
>  
>  The goal of Landlock is to enable restriction of ambient rights (e.g. global
>  filesystem or network access) for a set of processes.  Because Landlock
> @@ -388,10 +388,18 @@ The current thread is now ready to sandbox itself with the ruleset.
>  
>  If the ``landlock_restrict_self`` system call succeeds, the current thread is
>  now restricted and this policy will be enforced on all its subsequently created
> -children as well.  Once a thread is landlocked, there is no way to remove its
> -security policy; only adding more restrictions is allowed.  These threads are
> -now in a new Landlock domain, which is a merger of their parent one (if any)
> -with the new ruleset.
> +children as well.  Enforcing another ruleset can only add restrictions to the
> +calling thread's own policy.  These threads are now in a new Landlock domain,
> +which is a merger of their parent one (if any) with the new ruleset.
> +
> +.. warning::
> +
> +   Without ``LANDLOCK_RESTRICT_SELF_TSYNC``, enforcing a ruleset leaves
> +   existing sibling threads' Landlock policies unchanged.  To sandbox the
> +   whole process, use thread synchronization when available (see
> +   sys_landlock_restrict_self()), or enforce the ruleset before creating other
> +   threads.  Successful thread synchronization replaces sibling policies with
> +   the caller's resulting policy rather than adding a layer to theirs.
>  
>  Full working code can be found in `samples/landlock/sandboxer.c`_.
>  
> @@ -688,6 +696,31 @@ both before and after the enforcement.  It is also possible to pass such file
>  descriptors between processes, keeping their Landlock properties, even when some
>  of the involved processes do not have an enforced Landlock ruleset.
>  
> +Sharing io_uring rings
> +----------------------
> +
> +A thread that can submit work to an :manpage:`io_uring(7)` ring may be able to
> +use credentials already saved on that ring.  This can let it perform new
> +operations that its own Landlock domain would deny, without changing that
> +domain.  Do not share a ring with threads (or processes) that should not be
> +able to use those credentials.
> +
> +``IORING_REGISTER_PERSONALITY`` saves the registering thread's
> +credentials as a personality on the ring.  Threads submitting to the
> +ring can select a registered personality in the submission queue entry.
> +
> +With ``IORING_SETUP_SQPOLL``, the polling thread uses the credentials
> +saved at ring creation when submitting requests, even if no personality
> +is selected.
> +
> +Enforce the intended policy before creating an SQPOLL ring or registering a
> +personality, so it applies to the thread whose credentials are saved.  Later
> +restrictions do not update the saved credentials.
> +
> +For deliberate delegation, a sandboxed thread can let another thread open a
> +file on its behalf using a registered personality.  Applicable Landlock
> +checks on that open use the domain saved at registration.
> +
>  Compatibility
>  =============
>  
> -- 
> 2.56.1
> 

Reviewed-by: Günther Noack <gnoack3000@gmail.com>

Thank you, this is really nice!

You were right to rephrase it that way, this version is accurate
without over-documenting what io_uring should document, it strikes a
better balance in how specific it is about what io_uring does, while
still being to the point about the risks in the Landlock context.
Excellent! :)

–Günther
