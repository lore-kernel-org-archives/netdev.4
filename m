Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957483;
	b=dAMjn7Us7Q7OKBnAz1Ss5hMlv4Uovg+ZZ1RG9M+PmzKJ2cadVjuTvRVbMXl+m9ZdlxoY
	 VaWt3xkh2i0mu1fgLzwqlgxNe7QtjAflaSHUT/PiseQEweBVMNNGDnbAd9TcbdplWTZWe
	 eQBA1La1EL9e+GgGsJYnC3uQbhSSUn1erSHQIRLP5tCjf2QF44oYDORY1IS8YinCmNc0p
	 +0Ik5VVVF8q9mQ96auNOnuwoE3NooxnuVFggv10n1ZTK4sRvzVw9Uu0nPX1X2iUXYFFy3
	 rDS9nKCgk6vxuaCr4fIr3exmTKXLA+ALJYkGf8JCS0v6NvQT+wdds83uudXLwQdwVhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957483;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nrzsc78BFGCJp0zbCMgcHNGXBxTE1zbIMm7GkMY6srE=;
	b=DhdqOKBOj3EKdgp6vJqC0IDbuRvQ2VUNWFlv7IdvNKwD7WzFEv1f2FwmCLJ/cgFvi7dH
	 VAejEbxqsnhbNv20iRcbUZ+QxvKZZ22EC44eZfykzIBr6sR3lL27BVAJPhyzTeYEG+In0
	 vD4x6gRhl2ccg7ZKGMJtpUYb2HuVY/xF/OIpK+87asBtI+8d1pttRLDWeRRfnTpR6ILdC
	 nY+5h4Fqz8Rmh5IuA/qbwVUB0tR4ivRZTo+0VcG1XUaF7RmO7uDoMN+O4pAHDEJNiVU/U
	 IcwDPdQ+5F97uWJbh+wlPE6Mv4f0cur7gg/0nFRp10Wtyj2bZ5fTPuL2lWOUKUELmVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZ0utOA8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD90606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 16:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZ0utOA8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAECF1F000D9;
	Tue, 22 Dec 2026 16:38:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957483;
	bh=nrzsc78BFGCJp0zbCMgcHNGXBxTE1zbIMm7GkMY6srE=;
	h=From:To:Cc:Subject:Date;
	b=KZ0utOA8yPFA+Wxm2LkNLuF3yMrxeX/vXQV+oM43rlKSLmat4xZZvJnYoA1uc/8yW
	 Nx8C/gDKuJCakOJx9zhBkt5/JT3HC2qRrAw2vR/3vrjBmW82FfOFUoALDAciHzA8LN
	 B59HrX797A7ZU30BHcYGCe4QPxS6Sxwtk7BXOZs9+fAJq/ygErifcX/EWiA8ERNrSb
	 nRCwCQY5mi8EOtT87CBcWdXjcElwMbhKiDzDx9sPwYvZCYnYvJOzfAawuqLXfbdmuJ
	 BAYKWQUuRLmxt5Sv6vMNO4q1lhz6K5vQ0oh7Yh4uAL4i8Bnoi/Wu59YiSlFmMxXHKb
	 2cwjq3rX3dejg==
From: Jakub Kicinski <kuba@kernel.org>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@google.com,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH net 0/4] net: add missing netif_device_present() checks
Date: Tue, 22 Dec 2026 08:37:49 -0800
Message-ID: <20261222163753.84577-1-kuba@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Someone at Meta reported that their machine crashed while playing
with switchdev modes on mlx5. Crash came from our stats collection
daemon which was trying to get qstats at the same time as the user
was changing the switchdev mode.

While, ideally, the driver should not be using the detached device
state as a way to work around locking problems (I think that's
what's happening here?) most of net's driver facing APIs already
check that the device is present. So qstats not checking feels
like a legitimate gap.

Patch 1 fixes qstats. I asked a bot to find similar bugs in
other APIs, patches 2-4 fix the bugs it found. There's arguably
more gaps but not as clear cut as these 4.

Jakub Kicinski (4):
  netdev: qstats: check netif_device_present()
  net-sysfs: check netif_device_present() in tx_maxrate_store()
  dcbnl: check netif_device_present()
  rtnetlink: check netif_device_present() for bridge SELF ops

 net/core/net-sysfs.c   |  4 +++-
 net/core/netdev-genl.c | 30 +++++++++++++++++-------------
 net/core/rtnetlink.c   |  6 +++++-
 net/dcb/dcbnl.c        |  3 +++
 4 files changed, 28 insertions(+), 15 deletions(-)

-- 
2.56.1
