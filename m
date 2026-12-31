Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798745635;
	b=Tz+x7ses006CAQU72uqBSPG6ukFunSE3fMspJPaBbR1jjmCRHmWb3oEaHig9+dGJRYwU
	 NFPlSfZ6OD5IAD1ijRhV1IuN/JLYKvI2Gyo7wATMAWOjgwsqCT543gksi91nCfTu5DM6o
	 uBa9ZU/zNKwQCY4pm1HAF5AQ9QasGa2Qxe+xrSKmTeDbxnyH8m69H+kXyZ/N/UoHE3fEX
	 S1YAwr5LSzukHmG07TUa/zzW2XUggiEeKcab9Jj2wMTNAtSRZJL7ZfO+nPBZ/JqUfls6B
	 HGxkYUAuqWj6b98FutBehvrU94eNNRBba0svRLmWD8AwAkEWttq19DzMEf4DhwlR0hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eWU11mPKStJ5LeKaMKYreGE+tRz2suLKvuwWra9J0lA=;
	b=1AjIiW2Xo5PEPg2CHlzUHZt9jSk8qyPnGmABh9GRCmuHpNYapxjO//5H9RzRNu8KKiEL
	 CISwNCSXVHrPXfgTIv2zqaDchkLW+7oLJM9618NpLTeZH6C5JPZza326GxgeaZ6a2Acxw
	 hBzeGhQ0ZDMvpgdQ3mRi9znZgHg8tIxRcs0aKWsy6X88Xq+HVm/x9dRATb89Hy0WZGwqo
	 hZumVUto/Ee3IYeGgrPeAhUrThbKzgvsv/AcB01rnvryNuQrEeyZN3XL/DL4+HkSEtLvr
	 nRRsJXAOQkS3rfl3kN9rqL8Kyz8Kq3BfUPZf7c/y8Gg5OX/2LgZXQTN9Ry3oLvFdZ0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JiFJ5PCr;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3232D606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 19:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3232D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JiFJ5PCr
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so4100733b3a.3
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 11:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798745633; x=1799350433; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eWU11mPKStJ5LeKaMKYreGE+tRz2suLKvuwWra9J0lA=;
        b=JiFJ5PCrR90eJq4K9wOhackDiQ1ybyFOZG5qiipcsMLqZ1qUKXqa8B4RZadXBARqvq
         lhU1K4izNGM/nwwXoLU/CCkZ+f92Pd/l11BIjBKCuf0cCyGQpjxTT7Xe1i0ckQT+T/4i
         GzKyuPwL5Df8GIgIlW1TgDdKtTeKHWyjdaF5UpCT3BHe7gas18X1u/3TkLurypLVQ0ED
         ZYRpteLrgYePOkqZpHKKX2+JuXf9fuF5CIYxeNiA7+12CCPf8TSFbNsfP557Ov/MQW+v
         eGTzc8SlR5Nf1mlNPCXQvOYwEUcXhAIxGMCqcN6gekO1BSfh/KxMBwils7Imo6VgctU9
         sSVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798745633; x=1799350433;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eWU11mPKStJ5LeKaMKYreGE+tRz2suLKvuwWra9J0lA=;
        b=d17Ky9j63K1auyNzJHdIPqksBPVK8fhuhBOcxnV/xBmWPx6HD6iPRi2sfQoNsyzY0t
         HDgGu/4Z0RWboGW2eA0IH7smiB0HFvwL2KdlLZYBQDN4WS6JvNreuWpHYjiueVzEEC9B
         ogh3+LNwCsdAgHJe/ySk5HESAO4xPbbUSaivKPkhEajK4fpzPzeDYY29oASE7HuQMqXO
         26W5hWSx8bwNLyLtQznvNXFVD8Qzs/yc6id1xreLgDRfsWqunyfG5iUmS6YodRNWgGO/
         ZUY3HXupPMk/SExT2RXbvMrqwj2evoHAo67CD7If1UpSu82wf/7cY3f3OLC4ZpVXrZi8
         SXKA==
X-Forwarded-Encrypted: i=1; AL+hErGjLqbVh49ulmaOu+PAmgi/qpUWUq0sfUr8Kk7+QCXgbumuY7IwO/dbZP9HRi6C3Wyn+W245tM=@vger.kernel.org
X-Gm-Message-State: AB4q+uElfLRCife7SNolcvNSGEKisvtCusplylg0kx2x33E8KbfRe4hE
	KMvyprlDctpmlVxCM7+MIwJF7AkasDGuL6y4KpFRNM0gv+BDMdHeXs0F
X-Gm-Gg: AZFdTZe5t1Cmh5SU+lUxGTWdIaGZH4QQ1HdgvkolKJRfbx2b9j6Ap12ZpQ8wbO2wM1z
	7ENcaW7rAO9cVEqYN4gyHYe27IHry/7NiUQ8E5qYq+4y30rOF4e9mMNTr1hBlK0ZBQZnP9XhRHe
	xoUtgedLDUKVNNDDoTLV0v9pG7W+KzukSrO5PXGOF8zaL/u8Opm7UY4EznbpCxF1D8jphQGZaOF
	rarPsX4SB0FJjPiZpEa+mQWAqjt23OT3h9hs655Bq0YrdQFe0Nsd5Hh+NiwUqjNqYV+NFtXH2bi
	JXBxDCedva3QUkZW65MVutwzrgUQxYz8H55MZW5tVRTPXS2TKWgZUBXcyAxKiq+wY7ct5IxzWSd
	16KBf30DAx25+5AOzS1sGwxmg9WiK5C6vqnY5CeLWG1QpXM506EbqNwOsjb6JMkG4jZ5KfGeA6U
	6RgiMDgBDBw8NQoOMDvyQ6qehPlOkuP7DcivoV480ayvp/2p5hJplluJoaY0vG55/OPjuJ82zra
	ELmbVgWO1CPcUkqfX/yExqx5LfQqdwtk7PQ5a6bwPjKoj65kzYxDzgO8f/GjzMrF+ZcCaS5632C
	uSyuLKri3OOSxp7sJJwNkzycaMdzr6aqFx8+aRKSNRzSOiQPnSxne9KdAstIQDq3n+mDZtqFEan
	/0ffxSLlS
X-Received: by 2002:a17:90a:d443:b0:3bc:78ba:c891 with SMTP id 98e67ed59e1d1-3bc78ca215fmr10947517a91.21.1798745632472;
        Thu, 31 Dec 2026 11:33:52 -0800 (PST)
Received: from localhost.localdomain ([182.69.132.232])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm60595243a91.5.2026.12.31.11.33.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 11:33:51 -0800 (PST)
From: Arnav Garg <gargarnav2007@gmail.com>
To: sgarzare@osdev.it,
	bobbyeshleman@meta.com
Cc: mhal@rbox.co,
	decui@microsoft.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	stable@vger.kernel.org,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	linux-hyperv@vger.kernel.org
Subject: [PATCH net v2] vsock: drop the transport of a failed connect() in listen()
Date: Fri,  1 Jan 2027 01:03:41 +0530
Message-ID: <20261231193341.8077-1-gargarnav2007@gmail.com>
X-Mailer: git-send-email 2.50.1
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

If connect() fails, the socket goes back to SS_UNCONNECTED but hangs on to
its transport. listen() is fine with that, so you can end up with a
listener that has vsk->transport and vsk->trans set.

The virtio receive path doesn't expect that. It skips the transport check
for TCP_LISTEN, and virtio_transport_space_update() uses vsk->trans as a
struct virtio_vsock_sock as long as it isn't NULL. If the failed connect()
went over virtio too, no harm done. But on a Hyper-V guest vsk->trans is a
struct hvsock, so a loopback connection to the listener takes tx_lock on
top of hvsock::vm_srv_id. That starts with the local port, so the lock
looks taken and the CPU gets stuck. Any local user can hang the guest.

Drop the old transport in listen(). There's no need to call its release()
first, an SS_UNCONNECTED socket never got connected so there's nothing to
shut down. listen() after a failed connect() still works.

Fixes: c0cfa2d8a788 ("vsock: add multi-transports support")
Cc: stable@vger.kernel.org
Suggested-by: Michal Luczaj <mhal@rbox.co>
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Arnav Garg <gargarnav2007@gmail.com>
---
v2:
 - just call vsock_deassign_transport() in listen() instead of the full
   reset, no new helper (Michal)
v1: https://lore.kernel.org/netdev/20261230082915.47911-1-gargarnav2007@gmail.com/

Tested on mainline with KASAN and lockdep, using a small fake G2H transport
that copies struct hvsock and hv_sock's init/connect. It still crashes
without the patch and is clean with it, and vsock_test over loopback
passes. I saw the original hang on a real Hyper-V guest (Azure), but
haven't run the fix there.

 net/vmw_vsock/af_vsock.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 4d37980f4..d755c3361 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -1989,6 +1989,11 @@ static int vsock_listen(struct socket *sock, int backlog)
 
 	vsk = vsock_sk(sk);
 
+	/* If a transport is inherited from a failed connect(), drop it.
+	 * No point invoking transport->release() for unconnected sockets.
+	 */
+	vsock_deassign_transport(vsk);
+
 	if (!vsock_addr_bound(&vsk->local_addr)) {
 		err = -EINVAL;
 		goto out;
-- 
2.50.1 (Apple Git-155)

