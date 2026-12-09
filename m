Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836355;
	b=O2DmH4OqBfvA4y8kCmiiLRVZwAYpe4F2mfTXHEmZb8ZVd8IHYrRqI1vqGIHU7df8ThI+
	 gOITZO0da4Xczblwz/rYGDTRRHoGmp6cija+LoGDAHcs1TNq0ZHBWRc/T+AW4z2eb1JE4
	 y4DsX0YtjLN0n92kH4633uY1DzuI3KBXzBOZQuxzuBFw6h+OKK8hlThya7taSiEC3U18j
	 c0oCEGkq1xBGnWbASMsEQrkvp3xqY8qqlp9tlkOSUHFYq6pArLjLg5+1orm7TCLeX4qbg
	 QdHTTvkAuO2JAoLUqkGYsLdN/YqdbKMs3LuDf3SvOt29qs2vdAj8A5quyOYZfLalIKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=1Ns0g2C3X6bIEsYXtd7906NJA79S6iS5vVBF9Ak8G88=;
	b=C4m17APT7EIW4G+yibQoGyx/SaWmUyVdmgPHwADE07F3UFfPbQxBQH48LgmuQHAkNdyh
	 +K4nUPvGw9Mtzb/1o67yDFoL199l+ihROxb7sSyi8PsuVGpDTl4nh8ZFoTLqLG48nwzUZ
	 rnmQRQQVu9DTcS8JvUCYS1KJb4Q+1A8s9etVKAVxILC1UcrM/oDVQv674H90urztzRyrf
	 01LJhwDqfftQVApFcEcs3Q0wDWFXtik6wkD7my+u37eNM4oAJL6AXb4OhWXgAz6FCOXRd
	 ErC0jV18ptf4lPmq+Vi6u6A/uO8XLO+DMJo7fyjUJ/+gLjQLpZZ5do6R98wqWGtQUUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hOxiEWn9;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D42606A338
	for <landlock@lists.linux.dev>; Wed,  9 Dec 2026 17:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41D42606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hOxiEWn9
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48dee593f18so1013372f8f.3
        for <landlock@lists.linux.dev>; Wed, 09 Dec 2026 09:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796836353; x=1797441153; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Ns0g2C3X6bIEsYXtd7906NJA79S6iS5vVBF9Ak8G88=;
        b=hOxiEWn9+7fQe84L/t7WO+dMJW1SqIf8Oo1gViBRY8sKWdKhvt3nN/5cGZIN58nLEZ
         Ebw12yZ7bL0BFXYlGu6uPxIw23OnNn6/HOODDnMEA6ytg/YQkrQf2Hi63F2Eesu9Li6s
         /L0bTJEI/xIBYytp0ari7l24AsLIT7NA8mHZliv6KVJfSPf+lTjIOpkLhlaaypDciAh4
         rkANmQDNbdz8Gmgz7/L/LQjNOe71YJJTtEiKIXQ+MxdlRlmm6AihQFTRYO0XU8ocI1s7
         Rtq1otYl8w1UIgtSNhm5qk7pdB5Cbdf2GKGBFLSeNlY8oEn6gi/qarIX+ZHwqtJiPjsr
         OL9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836353; x=1797441153;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1Ns0g2C3X6bIEsYXtd7906NJA79S6iS5vVBF9Ak8G88=;
        b=v7iErrIyIHFAjlwhx5/9teiTMveOpOGE8D8KeYdDyxc9vsCMlKkU5FKbM7+sbeBVpV
         gJcmwfa+kALDKU/AjJRzBUqBH4BvDYf+G64rZMLZ79UV446xRzDZwYKZthpItTSib5FH
         JGz590Nq9Ru/+cfMVHYt7iZ0WSq3weGKvqiVjzvM+Qx6KPPbuHPsG+LGLLpVo9HRP2aG
         lbpCbXBqqlWwgSqFcXwiVfNp8gHFqlbcfFahjoSiEEfNn6TvzP/HMW/Sgu1D71BFyXse
         futfon7hORN1fHs4U4WD3VX8ePtlMQs2rUhfkj7SXy5gH22E1em07djxPNWJIdd6fd68
         jFxQ==
X-Forwarded-Encrypted: i=1; AL+hErGG94lwMn/2SE33qSVjnLgM4BCkB0mfNesmwLJFnKdETuPcjZaC/s3FWO9wJkUwVAq6fWId3Euw7Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z+HmoHAzfklEYHgL2uuTMk5U2HD17DbmooSsQke7dDsC2ALX0cm
	dCyxxM0fXqVzi0Tz4rU1Win5Onv5EkGOGkHGV9rsPvp7ns40r9iBPaAALdLv0jwDxg==
X-Gm-Gg: AZFdTZcB2YNDk5CkgK67LyamiXP7L85HazwUJEKcS/ehlL3TJYxodIPFrn6u7VdRDB2
	HARjQBGf9+Qk7bM5r/tdpmt8yQCp3XqHFRcA5f3XEOsKQ6OOTZhk0ULx3Kzw+ruxy5T/6VUcjZu
	Q0PL5EKDZALC/joT/CupyMsUFmQCq5qO2pv9NwJT9uiTbYq/qrZo32L2mK7BKLmeDQyWeqRwJz6
	6yQeDTsJPeXlUMJ3cnrQC7XbJM17jYZDvjUHPZmqLH+tTWIAgmpXtaeapFOb0e2sKtn4Ps//REU
	175ZEO7X3YGAKdUiLShQrEcm4xxViKPMyZ94Fb/twRM0tMoX6P3l14FCZEs7h9CSc3ZWPWclFwi
	GEpGwJ4lHxwKtp23slb35AGzlGzchFBp7r8PWjmoFtx9Mm512YqOlEa8FvetdAj7KOdn3P/Ps5R
	SmTjVW8LByXkpk/Ykbkb2TkUK3j527/edKWx7P1wnVRQXY3SRiVdvuiQzwxiaDUhMcSYvaA2bP2
	Y+Rfd+/jwEQbZMb8W1lOw4sDh6B9Qtlqc6pVz0wKstVw+4eTyQDY1aE/IT7rPCvEdqoE+DtNHxs
	wRtnVUl4rYOBE3tuYCW5/lsks1maDhUUyB5nEXSW1vZoNRi53RmTqYQqnj+Hfy0qPwjj5nEmRbM
	PDB2+
X-Received: by 2002:a05:600c:4eca:b0:4ba:73f:ef5 with SMTP id 5b1f17b1804b1-4bc0ed4beffmr69237065e9.34.1796836352936;
        Wed, 09 Dec 2026 09:12:32 -0800 (PST)
Received: from google.com ([2a00:79e0:288a:8:4f00:2eff:e10c:6fe7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f265dbdsm27433255e9.2.2026.12.09.09.12.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:12:32 -0800 (PST)
Date: Wed, 9 Dec 2026 18:12:24 +0100
From: =?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>
To: =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>
Cc: Bryam Vargas <hexlabsecurity@proton.me>,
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
Subject: Re: [PATCH v3 2/2] landlock: Document the access-control threat model
Message-ID: <axmL-Ko3KhNorOZ2@google.com>
References: <20261207202349.2805999-1-mic@digikod.net>
 <20261207202349.2805999-3-mic@digikod.net>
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
In-Reply-To: <20261207202349.2805999-3-mic@digikod.net>

Hello Mickaël!

Awesome, thank you for the update to the threat model!  This is
looking much better!  Still some comments, but mostly wording nits to
make it as precise and unambiguous as possible.  I'm overall quite
happy with this.

On Mon, Dec 07, 2026 at 09:23:48PM +0100, Mickaël Salaün wrote:
> Landlock restricts a task's ambient rights, as described in the original
> submission [1].  An enforcement report needs to distinguish a missing
> check from use of authority already granted or an operation that the
> policy never restricted.  The general kernel threat model does not
> describe that boundary for a Landlock domain.
> 
> TCP and MPTCP illustrate why this distinction matters.  The TCP rights
> apply to TCP sockets, not MPTCP sockets, even when an MPTCP socket
> communicates with a plain TCP peer.  Extending the TCP rights to MPTCP
> could turn operations allowed under existing policies into denials.
> Separate rights let Landlock extend coverage incrementally without
> changing what those policies restrict.
> 
> Document how to identify the applicable restriction and subject.  A
> missing check on one operation differs in impact from losing an
> inherited domain, and other mechanisms may still deny the operation.
> Link to the userspace guide for file descriptor rights and credential
> selection.  Retitle the document to reflect its focus on Landlock's
> security design.
> 
> Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Cc: Günther Noack <gnoack@google.com>
> Cc: Jonathan Corbet <corbet@lwn.net>
> Cc: Leon Romanovsky <leon@kernel.org>
> Cc: Paul Moore <paul@paul-moore.com>
> Cc: Shuah Khan <skhan@linuxfoundation.org>
> Cc: Willy Tarreau <w@1wt.eu>
> Link: https://lore.kernel.org/r/20210422154123.13086-1-mic@digikod.net [1]
> Closes: https://github.com/landlock-lsm/linux/issues/64
> Signed-off-by: Mickaël Salaün <mic@digikod.net>
> ---
> 
> Changes since v1:
> https://patch.msgid.link/20260707210336.2060040-1-mic@digikod.net
> - Classify the documented operation rather than its effect alone, and
>   cover loss of restrictions without an explicit domain transition
>   (pointed out by Noack).  Distinguish intentional TSYNC policy
>   replacement from such loss.
> - Classify a missed check as under-enforcement even if another mechanism
>   denies the operation.
> - Describe per-category permissions alongside access rights and scopes.
> - Make the TCP example hinge on the socket protocol, and explain why
>   separate MPTCP rights would preserve existing TCP policies.
> - Distinguish an open file from a new open relative to a directory FD
>   (suggested by Noack).  Refer to the userspace guide for file
>   descriptor rights and io_uring delegation.
> - Clarify that userspace chooses best-effort fallback; the kernel
>   rejects unknown handled rights.
> - Keep impact brief and drop the sandbox-construction guidance and
>   duplicated limitations and logging details.
> ---
>  Documentation/security/landlock.rst      | 94 +++++++++++++++++++++++-
>  Documentation/userspace-api/landlock.rst |  4 +
>  2 files changed, 94 insertions(+), 4 deletions(-)
> 
> diff --git a/Documentation/security/landlock.rst b/Documentation/security/landlock.rst
> index 98c2e7139e8d..934bff3a6c21 100644
> --- a/Documentation/security/landlock.rst
> +++ b/Documentation/security/landlock.rst
> @@ -3,12 +3,12 @@
>  .. Copyright © 2019-2020 ANSSI
>  .. Copyright © 2026 Cloudflare, Inc.
>  
> -==================================
> -Landlock LSM: kernel documentation
> -==================================
> +=========================
> +Landlock: Security design
> +=========================
>  
>  :Author: Mickaël Salaün
> -:Date: November 2026
> +:Date: December 2026
>  
>  Landlock's goal is to create scoped access-control (i.e. sandboxing).  To
>  harden a whole system, this feature should be available to any process,
> @@ -29,6 +29,92 @@ constraints can be added.
>  User space documentation can be found here:
>  Documentation/userspace-api/landlock.rst.
>  
> +Threat model
> +============
> +
> +This section concerns policy enforcement.  Vulnerabilities in Landlock's
> +implementation, like those in other kernel code, are also subject to
> +Documentation/process/threat-model.rst.
> +
> +What Landlock protects
> +----------------------
> +
> +A Landlock domain is the policy enforced on a thread.  It is attached to the
> +thread's credentials, inherited by its children and preserved across
> +:manpage:`execve(2)`.  Its restrictions come from the rulesets enforced in
> +successive layers:

Maybe add another bullet point here:

  * An attempted operation is allowed in a Landlock domain, if it is
    allowed by each of its layers individually.  The enforcement of an
    additional layer can never lift an existing Landlock-enforced
    restriction.

(...to drive the point home that the checks done by the layers are
independent of each other.  We've already had bugs where we've
accidentally broken that invariant, like the recent "refer" bug.

I also rephrased this in terms of "when is a single attempted
operation allowed"; the union/intersection wording sounds precise but
feels a bit unclear without first defining what the sets are.)


> +* A layer declares the access rights or permissions it handles.  Its matching
> +  rules grant exceptions to the restrictions, for example to open files beneath
> +  a directory or to exercise a particular Linux capability.  For a given
> +  access, the grants from matching rules in one layer form a union.

* "Handling" is Landlock lingo, and not clear without explaining it, IMHO.
* Rules match an attempted operation, not a layer; I'd drop the "matching".
* "The grants form a union" is a bit unclear without explaining what
  the set is; I assume the idea is that an attempted operation is
  allowed if one or more rules match?
* (Nit: I would set terminology in italic, since "handled" and
  "permissions" can otherwise be understood in a more general sense.)

Suggestion:

  * A layer specifies the operations that it restricts by declaring
    them as *handled access rights* or *permissions*.

  * A layer's rules grant exceptions to these restrictions, for
    example to open files beneath a directory or to exercise a
    particular Linux capability.  An attempted operation is allowed
    under a Landlock layer if and only if either the operation is
    unrestricted, or one or more of the rules matched it.


> +* A layer can scope an outgoing interaction.  For example, it can restrict
> +  signals sent to other processes to recipients in the domain it creates or in
> +  descendant domains.

Optional suggestion:

    "A layer can scope an outgoing interaction to stay within the
    bounds of the newly created Landlock domain and its child
    domains.  For example, ..."

> +* Some restrictions are implicit.  For example, a sandboxed tracer thread can
> +  only establish a tracing relationship with a target thread in the same or
> +  a descendant domain, regardless of the rights its rulesets handle.
> +
> +The domain allows the intersection of the accesses allowed by its layers.  A
> +thread cannot regain access by enforcing another ruleset on itself.

(As mentioned above, I'd move that to the top of the bullet points
above, so that it's clear why we are talking about layers
individually.)

> +Threads of
> +one process share an address space and are not security boundaries.  A
> +successful sys_landlock_restrict_self() call with
> +``LANDLOCK_RESTRICT_SELF_TSYNC`` replaces the sibling threads' policies with
> +the caller's resulting Landlock policy rather than adding a layer to theirs.

Nit: Maybe use the manpage-link syntax for landlock_restrict_self(2).
(Otherwise, sounds good - this is to the point.)

> +
> +Authority already held
> +----------------------
> +
> +Adding a layer does not revoke rights already attached to an open file.
> +Those rights stay with the open file when its descriptor is inherited or
> +passed to another process, even one in a less restricted domain (see
> +:ref:`landlock-fd-rights`).  In contrast, opening another file relative to a
> +directory descriptor is a new access: the descriptor identifies where to
> +start lookup, not which files the task may open.

Nit: I would suggest a new paragraph before "In contrast", because
it's a separate point.

Maybe: s/In contrast,/However,/ ? -- It might be surprising to some
readers, when seeing it through a "Capsicum" lens.

"...is a new access" is a bit unclear; maybe say "...is checked solely
against the calling thread's Landlock domain"?


> +Landlock can restrict a caller's access to a service's socket, but work
> +performed under the service's own credentials is subject to the service's
> +policy, not the caller's.

Nit: A "service's socket" can be both a server-side and client-side
file.  Maybe say "Landlock can restrict outgoing connections to a
service's socket" instead?


> +For asynchronous work, the submitting thread and the credentials that govern
> +the request can differ.  For example, an io_uring file open can use a
> +registered personality's saved credentials (see
> +:ref:`landlock-io-uring-credentials`).

Nit: "credentials (including the Landlock domain)"?  It might not be
clear otherwise why credentials are related to that.  Seccomp is
managed outside of credentials as well, after all.


> +Classifying a report
> +--------------------
> +
> +Identify the documented operation and the Landlock restrictions that should
> +have applied to it, including which credentials should have governed it.
> +Consult :ref:`userspace-api/landlock:Kernel interface` for the scope of each
> +control.  A Landlock restriction applies to the operation it covers regardless
> +of which system call performs it.  For example, the TCP connect right covers
> +connecting a TCP socket, even implicitly.  It does not cover connecting an
> +MPTCP socket.

I'm not sure what "even implicitly" alludes to?  After "regardless of
which system call", I would have expected the example to be something
like open(), openat(), openat2(), opens through io_uring?  (Should we
maybe document the non-coverage of MPTCP with the TCP rights?)

> +

Above this list, maybe have a sentence leading into it, like

    If possible, classify the bug into one of the following categories:

> +* **Under-enforcement:** Landlock fails to enforce an applicable restriction,
> +  even if another mechanism ultimately denies the operation.  Unexpected loss
> +  of an inherited restriction is also a security bug, even without an explicit
> +  domain transition.  The sibling synchronization described above is
> +  intentional.  Holding a capability does not exempt a task from an applicable
> +  Landlock restriction.

"Loss of a restriction" feels almost like a double negation.  Why not
phrase it in terms of an attempted operation, e.g.,

  * **Under-enforcement:** An attempted operation is allowed where it
      should be denied. [...]
  * **Over-enforcement:** An attempted operation is denied where it
      should be allowed. [...]  

I feel that the circumstances captured in the "where it should be" are
already sufficiently explained elsewhere, e.g. we do say above that
restrictions can't be lifted by enforcing an additional layer, and
that sibling TSYNC is on purpose.

> +* **Over-enforcement:** Landlock denies more than its contract requires.  This
> +  is a compatibility bug, not a bypass.  An intentional implicit denial is
> +  not over-enforcement.
> +* **Not restricted:** A policy can leave a covered operation unrestricted if
> +  no explicit or implicit restriction applies.  An operation outside
> +  Landlock's documented coverage for the running ABI and kernel configuration
> +  is a coverage limitation.  Best-effort sandboxing is a userspace choice:
> +  the kernel rejects unknown handled rights (see
> +  :ref:`userspace-api/landlock:Compatibility`).

Nit: Call the last section "Non-restrictable operations", maybe?
These are the reports about "missing features", if I understand
correctly?  (For example, the one where there was an IOCTL-like
interface in io_uring that had operations which we otherwise
restricted with the ioctl_dev right?)

I do not follow what you mean in the first sentence by "a *covered*
operation"; if this is referring to cases where people do not "handle"
an access right and are then surprised that it is still allowed, I
think that follows from the existing documentation, and I don't
remember a report like that.  Maybe drop that sentence?

(I generally think that boundaries between the first and last category
are blurry; people who find a "Not restricted" case might perceive it
as a "Under-enforcement".)


> +For an enforcement bug, distinguish a missed check for one right from loss of
> +an entire domain; other access controls, including DAC and other LSMs, still
> +apply.  Follow Documentation/process/security-bugs.rst for security reports
> +and Documentation/admin-guide/reporting-issues.rst for ordinary bugs.  For
> +coverage requests, see :ref:`userspace-api/landlock:Current limitations` and
> +the `Landlock issue tracker <https://github.com/landlock-lsm/linux/issues>`_.

Very good.

Minor: Maybe be more explicit about looking at docs and issue tracker, e.g.,

  Before filing a feature request, please check for duplicates in
  :ref:`userspace-api/landlock:Current limitations` and the `Landlock
  issue tracker <https://github.com/landlock-lsm/linux/issues>`_.

> +
>  Guiding principles for safe access controls
>  ===========================================
>  
> diff --git a/Documentation/userspace-api/landlock.rst b/Documentation/userspace-api/landlock.rst
> index 0fa4bfb4817e..d09d30d25ab0 100644
> --- a/Documentation/userspace-api/landlock.rst
> +++ b/Documentation/userspace-api/landlock.rst
> @@ -669,6 +669,8 @@ for writing, sidestepping the ``LANDLOCK_ACCESS_FS_TRUNCATE`` right.
>  
>  The truncate right is associated with the opened file (see below).
>  
> +.. _landlock-fd-rights:
> +
>  Rights associated with file descriptors
>  ---------------------------------------
>  
> @@ -688,6 +690,8 @@ both before and after the enforcement.  It is also possible to pass such file
>  descriptors between processes, keeping their Landlock properties, even when some
>  of the involved processes do not have an enforced Landlock ruleset.
>  
> +.. _landlock-io-uring-credentials:
> +
>  Sharing io_uring rings
>  ----------------------
>  
> -- 
> 2.56.1
> 

Thank you for looking into this!  I think this is time well invested
and will result in fewer mistaken bug reports.

—Günther
