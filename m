Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.25.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675048;
	b=Xme3Ce04pn8maztjS+g5uFjy/mV1GABZmTUyO93FBNAyKZJyqL+W98LbvXLo52WCO3Y3
	 6YSGwqWKV3qjmT/EAmcnml4aJjO+62NtsHOI61d4eITJfxw1SYCBmsfEblt8tNM5TVFxv
	 IKIwWqt8QxSJschhPmwQtk+mmZIJcZDh/Y4vBLYdJ3Es58psIQ+r7xHln0HNRE3fBgKR9
	 QESbmLdZQKr+bvErjSoKFRexVfwvViVXXKaq/f7LDeFsDgICZDzYP2CcxzrgHT1Ie4W9k
	 tFaw/rPE0l84jA82+nSpc6BwZwr/Eta23eBMb27fpKFOM2KcszmckwPD8iCVnvcef9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675048;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Infomaniak-Routing;
	bh=cQd2pgpd7bXBpTmt+lKhTPQBvcJXr/tWqvfOhcsU4Jo=;
	b=TQoHMBhjQRlHsFN02kKgRwhmcLW1+BxpxlcB0LPLUf5qI7oq6Jlr7zAgh0Td85xS/+5p
	 FgD0HBdZ4+ORQ1ZIjXblGrK0OFxwpprORMl5kr6P9v3FFYayS2ljE6+777D2WQLi/c1PP
	 gIupKjZdW7aYL+p9FhltWxLOFSgqFeMugx71Jy3B8tXd6OpNjeJrKblxOTi/rV9P1NR9s
	 b4RkBMcwJHjByNOK6LvBCyh/NJbrJVCnaC34w0BAmQXWdXFk6S55j6VkA5SjSYRnrVv7o
	 GO3touC+4ZUknbHgReEjPn72rP/Rb6FlIBv02bn/rbIdom/ZINk4dj1dvD6G/SLA5Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=ZLH7A2Ri;
	arc=none smtp.remote-ip=185.125.25.15
Received: from smtp-190f.mail.infomaniak.ch (smtp-190f.mail.infomaniak.ch [185.125.25.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A28606A336
	for <landlock@lists.linux.dev>; Mon,  7 Dec 2026 20:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2A28606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=ZLH7A2Ri
Received: from smtp-3-0001.mail.infomaniak.ch (smtp-3-0001.mail.infomaniak.ch [10.4.36.108])
	by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jjtq75hm1ztbt;
	Mon,  7 Dec 2026 21:24:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1796675043;
	bh=cQd2pgpd7bXBpTmt+lKhTPQBvcJXr/tWqvfOhcsU4Jo=;
	h=From:To:Cc:Subject:Date:From;
	b=ZLH7A2Ri2F7N9gGpxT4k8Jr+PWqFbxvSVWSGeDTu0LDLslBXh5UE1+q1ujkNsrYW9
	 eAX1aPsWgOPli+pB4fnaz879pphFJtEt94ZPvUP4RW7GbjB6qQegyvVHEoFDny5CTG
	 GkAOuAeLbhpMe8pjT+M830cN2F8mkndrJqEZ7nYU=
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA id 4jjtq53qrgzlN9;
	Mon,  7 Dec 2026 21:24:01 +0100 (CET)
From: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>
To: =?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>
Cc: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Bryam Vargas <hexlabsecurity@proton.me>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jann Horn <jannh@google.com>,
	Jens Axboe <axboe@kernel.dk>,
	Jonathan Corbet <corbet@lwn.net>,
	Justin Suess <utilityemal77@gmail.com>,
	Kees Cook <kees@kernel.org>,
	Konstantin Meskhidze <konstantin.meskhidze@huawei.com>,
	Leon Romanovsky <leon@kernel.org>,
	Matthieu Buffet <matthieu@buffet.re>,
	Mikhail Ivanov <ivanov.mikhail1@huawei-partners.com>,
	Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>,
	Paul Moore <paul@paul-moore.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Tingmao Wang <m@maowtm.org>,
	Ubisectech Sirius <bugreport@ubisectech.com>,
	Willy Tarreau <w@1wt.eu>,
	landlock@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH v3 0/2] landlock: Document the threat model
Date: Mon,  7 Dec 2026 21:23:46 +0100
Message-ID: <20261207202349.2805999-1-mic@digikod.net>
X-Mailing-List: landlock@lists.linux.dev
List-Id: <landlock.lists.linux.dev>
List-Post: <mailto:landlock@lists.linux.dev>
List-Help: <mailto:landlock+help@lists.linux.dev>
List-Subscribe: <mailto:landlock+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:landlock+unsubscribe@lists.linux.dev>
List-Owner: <mailto:landlock+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Infomaniak-Routing: alpha

This series documents how Landlock applies policy to the credentials
used for an operation.

Patch 1 follows up on Günther Noack's io_uring documentation [1] with
guidance for sandbox authors on delegation.  Patch 2 helps reporters
distinguish policy bypasses from compatibility bugs and limitations.

[1] https://patch.msgid.link/20260728084509.218288-1-gnoack@google.com

Changes since v2:
https://patch.msgid.link/20261207171850.2666336-1-mic@digikod.net
- Clarify what authority sharing an io_uring ring can delegate through
  registered personalities and SQPOLL setup credentials (patch 1).

Changes since v1:
https://patch.msgid.link/20260707210336.2060040-1-mic@digikod.net
- Classify the documented operation under the applicable domain, not
  just its effect. Loss of inherited restrictions does not require an
  explicit domain transition (pointed out by Günther Noack).
- Distinguish intentional TSYNC policy replacement from unexpected
  loss, and clarify that userspace chooses best-effort fallback.
- Shorten the model, drop the sandbox-construction guidance and avoid
  repeating limitations (feedback from Jann Horn and Günther Noack).
- Add patch 1 to explain io_uring delegation in the userspace guide.

Mickaël Salaün (2):
  landlock: Document the risks of sharing io_uring rings
  landlock: Document the access-control threat model

 Documentation/security/landlock.rst      | 94 +++++++++++++++++++++++-
 Documentation/userspace-api/landlock.rst | 30 +++++++-
 2 files changed, 119 insertions(+), 5 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.1

