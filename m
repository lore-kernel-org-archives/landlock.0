Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810295;
	b=jqCXMVQUEuFDKOnyz+38xVrk/UpCLKPFN2nw+Qrawl+cHbMHSQiboYNLEN0OhpgOCOGh
	 dYnHFeNpa9HJLxV5TsbQKZ6xwpctPsCIFYOxlobvuYRJSvS3jnzR3u7zfHtegpBUYLbls
	 z8wVFy+aSzsH2IgcXPW7e/cJqlJv8nb4ANW+tqqqq26TfQx+AuMVty1MEEycqHKnZr8/i
	 IK6q61TszSl/Pk0TDMphQaY2beqNFrr9lpM3varwGpmaBTSWtjmOsZ/Pn4WBG+rspVvUF
	 EnpO7Y922N8TV1JlZxsfIsZAXtlClkfcCQcoTVKvoBQuklNra0O0oIuaYVxnRdGHzrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=CjAezUtJhg7KkDtTtH0Ofg6Ys9uIP/7lrEmsmc2C6Wo=;
	b=IwuNdvwjWXB0KIe6JCKayYsv4vdVefIm3jLEqwpm73jg77yF+DkRhSGorsDC/k/kKTyk
	 VGzTB/s7szTABobGLAXIYm/fF8sP3SrRFlHFgBK1VcEw5dEwgGFj/34YYb+CXh/WIsXdj
	 62+fFutevCTmzXPFvKINI39JWyGmQYeidwEOD2wmHlzTrELxKCw11qmt35p9UskVCRNql
	 4uS9y4mOz+s32gCx55+LuF26GmFMXgI+pMCranKa5YAN90yb6h0D1DdP7ot6Z6KgCZlqZ
	 CpS3VEbKstkX5WOrL9c4d31f+lWr+t2MdwSS8+0hWen+7Q3ZQucvRAlXH0QoExWdT0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LpvVSxlr;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 255CF606A31D
	for <landlock@lists.linux.dev>; Wed,  9 Dec 2026 09:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 255CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LpvVSxlr
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso345469f8f.0
        for <landlock@lists.linux.dev>; Wed, 09 Dec 2026 01:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796810292; x=1797415092; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CjAezUtJhg7KkDtTtH0Ofg6Ys9uIP/7lrEmsmc2C6Wo=;
        b=LpvVSxlrmM10ag2qBmoDxd/IfDJF7cqnxx9t0A0R8opknoEZ+ev/fu5TEOsRnJEr3D
         kcMiJtGZLme+tWy2f29Rl62bhaKMSiD3RBh95c5SbEs4+Xa1nd/cfAX+3K2Rp4zACcs0
         KT5I9J6oHCqtTBA65EFFYcPl4+drsrYVvgdcaufea9/f/qTVLrA9Vlsq/ARa6AsjEMF+
         hlOB7hUZz4GthPin4XLtEluQ7BY9CjIMPUEhuZg6yOjqEV4ZOwBQ+kyXVqCSsUuaJ4ai
         DIAam0T/vOk+O9+Sn+9w1NlpDzlvNiLeFMobv7j4HSKQnjXufzzIgDZQhrucDVd43MMv
         5E0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810292; x=1797415092;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CjAezUtJhg7KkDtTtH0Ofg6Ys9uIP/7lrEmsmc2C6Wo=;
        b=RUTuxu2GazW2zU1pQaDz3iwJL7x37DC7/wsyW8l1tzF/kSqowKzJs80MPRRfO72mBW
         zD/1ty+FQVDfId+rIZOHtyrgxhlSCKayZAXI5wF4b8fkYHcBG/ZQI8M/gJBftd8gsE74
         zwEbp+Kqod1qZZjGQHwlsJg+YuG/b1nmyY5EOdqhqxt/D+TEvHat9wbRhf56oZDoL2yC
         B9ZwwxTL5diijsmuhE8SaL7F0QMvw1K68tnMlaMt7FLyws0m66LFVJq4tY+A0Q0lArSL
         wCiyf851OSxF6aI9RicxhgiTnk0uMwgbQynIur4Ijt7RnOWPE3OToYo/19BJMOm0qifb
         aZBQ==
X-Forwarded-Encrypted: i=1; AL+hErHyx3K7puKBEySVYMDhS78xIg9FapaRu3y/gfLErd80/7cD33IpC6sgJ6idNxVLkzqZ274uNyhBJg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEGAfMA6bM9sKc6C94I6Y7DSrd+O5YgbFKy2EQOgHOXRlGKSu06
	MRPTvhlYOTH0WKo8k0jQrTjWNlVMr56uf0txkU7WYfHE6jSEnwVVyQxJ
X-Gm-Gg: AZFdTZcmnGMVuaatQ1mCoeD9udGPPd5uqpnwVtTG2Kby8GDAE9WJ1bw58tLIs+U7ol6
	hZvn3+ReXnkq+wfwrMrRV3PplsmQFOAf7vhtJolpBMFNf0lAyEcNWEWTiVA6TiTGCGGtL5SIChC
	yteMNMQ3fsjs/tN4sLGyXPFT+K4pNPP3lkk3sGkrW/omtynB7uPG5Wd64L6/wpWz8kdYsBtkfkL
	8Zs6D5VCLM8EAiz66I7N6Ue2oBvF2rpQDiSYo8pCugA3zJWRlLMCNzVTkGZYAqDxTj6lcRxVsZ0
	ewweC8TyPif8ZBmRCuYm9xFZ8DGEgSvocMNCmHQioUEdKd2HGGTL4AZC1JE2Tyl+o0nlFd1Jaqp
	+2gHFIhge/x5R3uy3BXW2ItLNeP2iKlv8sI/v5Jq/T3/0QGuZeR+c+qruMej2QoyLOgv9VsfEbD
	5uXIon7ADUt3wq6w+QXyF9M4HETdT4DHf/A1EXpj7V/nGOjfHRI61aTsgEJ/H6/AW8on+TsskrB
	YJKwxiR+fceuAwwfBnlCqxpXqI2ZQw7DY/JljuUO/CJf4FPu0QtoBph2oSobCIQybTA7kQ3/ybb
	cHaAMIjFu8g/L1kp5kvYN/xykuuzbCOnJ7S/RzOEuonRiHmzmkTF
X-Received: by 2002:a05:6000:2997:10b0:4a6:4f91:284c with SMTP id ffacd0b85a97d-4e049abfbc8mr3141521f8f.51.1796810292102;
        Wed, 09 Dec 2026 01:58:12 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0290061b6sm5003014f8f.34.2026.12.09.01.58.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:58:11 -0800 (PST)
Date: Wed, 9 Dec 2026 10:58:06 +0100
From: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack3000@gmail.com>
To: =?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Jens Axboe <axboe@kernel.dk>
Cc: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Bryam Vargas <hexlabsecurity@proton.me>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jann Horn <jannh@google.com>, Jonathan Corbet <corbet@lwn.net>,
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
Subject: Re: [PATCH v3 1/2] landlock: Document the risks of sharing io_uring
 rings
Message-ID: <20261209.e363682beece@gnoack.org>
References: <20261207202349.2805999-1-mic@digikod.net>
 <20261207202349.2805999-2-mic@digikod.net>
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
In-Reply-To: <20261207202349.2805999-2-mic@digikod.net>

(Adding Jens to the To: line -- could you please have a brief look at
my reasoning about io_uring below and confirm whether that is
correct?)

On Mon, Dec 07, 2026 at 09:23:47PM +0100, Mickaël Salaün wrote:
> Sharing an io_uring can expose saved credentials to other submitters
> without changing their Landlock domains.  Warn sandbox authors about
> sharing submission access and explain when to enforce policy so it is
> reflected in credentials saved by personality registration or SQPOLL
> setup.
> 
> Document the warning next to file descriptor rights to distinguish
> sharing submission access from passing an already-open file.  Use a
> file-open example to show how a selected personality can deliberately
> delegate authority under its saved Landlock domain.
> 
> This follows up on the standalone documentation patch by Noack [1] and
> the discussion of delegation [2].
> 
> Link: https://patch.msgid.link/20260728084509.218288-1-gnoack@google.com [1]
> Link: https://patch.msgid.link/20260617.aeNg7Aeseez4@digikod.net [2]
> Signed-off-by: Mickaël Salaün <mic@digikod.net>
> ---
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
>  Documentation/userspace-api/landlock.rst | 26 +++++++++++++++++++++++-
>  1 file changed, 25 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/userspace-api/landlock.rst b/Documentation/userspace-api/landlock.rst
> index 7cc5fde48262..0fa4bfb4817e 100644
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
> @@ -688,6 +688,30 @@ both before and after the enforcement.  It is also possible to pass such file
>  descriptors between processes, keeping their Landlock properties, even when some
>  of the involved processes do not have an enforced Landlock ruleset.
>  
> +Sharing io_uring rings
> +----------------------
> +
> +Sharing submission access to an :manpage:`io_uring(7)` ring can let
> +another thread submit new requests that would be denied under its own
> +Landlock policy.  This does not change that thread's Landlock domain.

Phrasing nit: Replace "...can let another thread submit new requests
that would be denied under its own Landlock policy" with "...can let
another thread submit new requests on behalf of the thread that
created the io_uring"?  (I assume that this is what would happen here,
and it might be a bit more specific to say it like that.)

> +Share submission access only if you intend to delegate that authority.

I was under the impression that "sharing submission access" is not an
explicit step for io_uring, nor is it an enforcable security boundary,
because write access to the ring's memory region is all that's needed
to insert new submission queue entries?  Am I overlooking something?

Yes, the *idea* is that most rings are used by a single thread, using
IORING_SETUP_SINGLE_ISSUER (see io_uring_setup(2)), but that is only a
performance optimization, not a security guarantee.  In my
understanding, the kernel-side io_uring rejects io_uring_enter(2) for
such rings, when the call comes from the wrong thread.  But that
system call is only a nudge to the kernel to initiate processing and
such -- the placement of submission queue entries happens entirely in
memory beforehand, I believe?


> +``IORING_REGISTER_PERSONALITY`` saves the registering thread's
> +credentials as a personality on the ring.  Threads submitting to the
> +ring can select a registered personality in the submission queue entry.
> +With ``IORING_SETUP_SQPOLL``, the polling thread uses the credentials
> +saved at ring creation when submitting requests, even if no personality
> +is selected.

Since IORING_REGISTER_PERSONALITY is a separate topic to the previous
paragraph, maybe set these apart with a suitable paragraph lead-in here?

Or just rewrite it in terms of bullet points, e.g.,

  Operations submitted through io_uring might execute under different
  credentials (and thus, under a different Landlock policy) than those
  of the submitting thread.  Known cases include:
  
  * Cross-thread SQE submissions to an io_uring.  These will be
    executed with the credentials of the io_uring creator (SQPOLL
    case), or the credentials of the io_uring_enter(2) caller.
  * Explicit credential management on io_uring using the io_uring
    *personalities* feature.

Maybe that would be enough?

> +
> +If saved credentials should reflect a Landlock policy, enforce it on
> +the thread creating the SQPOLL ring or registering the personality
> +before it does so.  Later restrictions do not update the saved
> +credentials.

Is it a guarantee that a SQPOLL uring won't execute SQE's on behalf of
a thread calling io_uring_enter()?

This paragraph feels like it is "advice for users", and as such, we
could maybe word it more strongly:

  If operations issued through an io_uring should reflect a Landlock
  policy, it is suggested to enforce the policy across all existing
  threads *before* setting up the io_uring.

(This is a bit stricter than what is actually required.  Technically,
the user could also do the enforcement single-threaded only, but that
is in itself already something that we shouldn't encourage.)


> +For example, a sandboxed thread can register a personality to let
> +another thread open a file on its behalf.  For that delegated open,
> +any applicable Landlock checks use the domain saved at registration.
> +
>  Compatibility
>  =============
>  
> -- 
> 2.56.1
> 

–Günther
