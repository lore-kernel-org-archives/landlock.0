Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.16.66.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663948;
	b=Fp3YGAHo53WvY/+O1WX1xyfGvrfbj9NMuRmPp7Oagt7kiNOQhwLssZtnj9skV+qD5fRC
	 vZqfxUqtkD5VQ30lCv5uFAoI7HLaF/x9qowjYM489BFP7A94R0CIFvREXQIDW6tS2nnq0
	 QnJkbZAbRK3V/8gwt9AJRpg0FJrkanS46ataAkcmt8kmm5agXqVOJr8a/ubsYEqoiCB4e
	 xsZnOsgO15W2JYHRcW8ANDaSbxRBzNu5T95Pd64EcmUgKWle0CDNA7tkrmz1a3Irl6OhF
	 Q+G3ATJiELfOSU+BpGpStO7ipZ8uT/vL75J0h9Z3eZ0srmmbeqjpt0kUFqpmD6PkT6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Infomaniak-Routing;
	bh=0xwAibg8r8lCTA6qENc6bFq7PtQGjRVbfN/NC80lVDk=;
	b=O6RqbhK8RA5PiQyDtM+Tb44rZlbe/qd/d4Wn/Fl4f7DKixU7Ul6jqsuRGZX6/rHEX+oD
	 EjKTgwes2Hshgrpir1I0YgjVQ4WZ2B3OsJgXw2ENWWoDqj/+r+Gi1k3gcfeJ0kVk5SyIa
	 5LbRBDDpEWAq5xdyhgRCyp30RW6EW0mLlPBB3jGVnx3Vpgfw6FzD7DALtCJEBcNoPMV4+
	 +lAT5hrC3I3UK1LyF/jDO4415bxNT8vw5Wlb0QpfoQL9+SJQ8froJPnvqfZXssfF+CsQM
	 QBK6kRGg/p1ws+3uXceKydL80Xkvnrfro0E8i+e6AfY5rI1Sg5iItFtOmbVSu8SRtCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=OF9qwLW+;
	arc=none smtp.remote-ip=84.16.66.169
Received: from smtp-42a9.mail.infomaniak.ch (smtp-42a9.mail.infomaniak.ch [84.16.66.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91BC2606A31F
	for <landlock@lists.linux.dev>; Mon,  7 Dec 2026 17:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91BC2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=OF9qwLW+
Received: from smtp-3-0001.mail.infomaniak.ch (smtp-3-0001.mail.infomaniak.ch [10.4.36.108])
	by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jjpjY4ZWMz2fs4;
	Mon,  7 Dec 2026 18:18:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1796663937;
	bh=0xwAibg8r8lCTA6qENc6bFq7PtQGjRVbfN/NC80lVDk=;
	h=From:To:Cc:Subject:Date:From;
	b=OF9qwLW+ItViY38vEarxckAO91AfvnJ5U8bsconfRoTvKcAEKDhfG/ddvnh6Vfyob
	 lMY9mGqcIoVjdwC7uxGUltl/09Y2kWgdRU14QILW/o08dPixcZOMe2ZbHLBERt/+pG
	 HwRjPLqI1Mx1kB+eL4PgK5N8xRVHR2AeoXQLsIZA=
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA id 4jjpjW1xw5z157;
	Mon,  7 Dec 2026 18:18:55 +0100 (CET)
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
Subject: [PATCH v2 0/2] landlock: Document the threat model
Date: Mon,  7 Dec 2026 18:18:46 +0100
Message-ID: <20261207171850.2666336-1-mic@digikod.net>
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

Whether Landlock should deny an operation depends on the active policy
and the credentials used for that operation. This series documents that
distinction without changing enforcement or the ABI.

Patch 1 follows up on Günther Noack's io_uring documentation [1]. It
shows how a submitting thread can open a file on behalf of a sandboxed
thread by selecting a registered personality.
Patch 2 describes how to distinguish a policy bypass from a compatibility
bug or a limitation. The two patches keep guidance for sandbox authors
separate from guidance for reporters.

The revised text was drafted with AI assistance from the mailing-list
reviews and checked against the io_uring and Landlock implementations.

Günther and Jens, does the revised wording in patch 1 capture the
delegation example and registration order clearly?

[1] https://patch.msgid.link/20260728084509.218288-1-gnoack@google.com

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
  landlock: Document delegation through io_uring personalities
  landlock: Document the access-control threat model

 Documentation/security/landlock.rst      | 94 +++++++++++++++++++++++-
 Documentation/userspace-api/landlock.rst | 21 +++++-
 2 files changed, 110 insertions(+), 5 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.1

