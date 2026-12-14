Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259204;
	b=xFIilpMgu7QgwC49NEwY2G14XFLPkEyPhaTm5Z+0mPyKiy5gMlXIlrVw7BuKqRLm5Q/7
	 QlSTDTUzOF9+NV6dj7tL2BoYkNgyMQ8xkSdjZER3u7OdPtmgK6Fvcx4kGp1nYP4HhRi7r
	 hw2CYh2S3RfgwTF0SEwmOeyLKs1iC9HMTvQmxsjsg/sLhcrODtvFhjQ/Qx7mSOrrPfmVp
	 hJGOD8f7qtEc/5YwW06sOkrQNvalFOs6rtjK3SdzpzX+FM7Nt3ZhQXEQNjmlDgna4V1cc
	 Mbvkv8brDrXOSeqYI2cGPEwTxOHQr7dZNyAXuUuqupjTTP6ACEYXHsgLSSAWW7wzyEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259204;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer;
	bh=6GEMu5NtAwOMhz94AcAmSlW+29a3w9Z/1AJs6CMHm70=;
	b=jNltfbuuilGxPGiwvqh/eLCCmruasQlJ4ffyQ3uui0mm7JX2/JGzd2IpHYPBjmkCCNLr
	 dGnh4i07uVNFeqtifixXJyEbkPov7tCO+8+SqyVaPKK+Ro9bpyvZYn66CJaz0kkp6GbWr
	 tAUInTAAOmaYG6OuS8EFVDV7wldlK/rfBpu+xQfmLxfNy9vUcmsuCW4NI0Gi5uGhxLu+p
	 ygW4rU7Id2N8nIt84zZHJuafQZ3dzgDaQ1V0w/axOrlewFqzwVFrfwdOR7kHJweHIXnUW
	 4IkeUossvivSE+zmRmjaIy139AbBB/AsK6U5crA305RcZh1SW85T5aJUS9s6qbBa18Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YKBN6R19;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE24606A32C
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YKBN6R19
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A165F1F01563;
	Mon, 14 Dec 2026 14:40:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259203;
	bh=6GEMu5NtAwOMhz94AcAmSlW+29a3w9Z/1AJs6CMHm70=;
	h=From:Date:Subject:To:Cc;
	b=YKBN6R19feVmbvP7iTbyPMfQ5sJAUZl+w5MeyyygFIbQSEmh3d1rLno1JJd80CJqm
	 9ABMV/zvx9B0fspQVzB2WVJzQ6ZxRfNpvIwYnt79wO/4zUqOrUn09mNiaK79REqZpr
	 5pstB/p3C6GFAa1/f2KeAYatg3wKMsrJpdjoWZ4R668d656+3h8YfrnTHPHaYcm+Hg
	 s+9EDt74f4CuKvYrFC5lnNfUw6KMnox2qvmScElzvF85l/O05nc2aAIREtstgzTT+j
	 /mhuE3aYnD9DJE7yeSPXCGyOckAwCZB4HKgpV7er0xD8Vx1fuA/8MdwnJkofsLalXU
	 aJ4F7hObD/W9Q==
From: Simon Horman <horms@kernel.org>
Date: Mon, 14 Dec 2026 14:39:53 +0000
Subject: [PATCH net-next] MAINTAINERS: Add dcbnl.h to NETWORKING [GENERAL]
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-dcbnl-maint-v1-1-e70c2cf241af@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQrCMBBA0auEWTvgxERpryIuYjLqgE5LEiQQe
 veGLt/i/w6Fs3CB2XTI/Jciiw7QyUD8BH0zShoGe7ZXsuQwxad+8RdEK5KfiC/eU7g5GMWa+SX
 tuN1BuaJyq/DYth10JM8wZwAAAA==
X-Change-ID: 20261214-dcbnl-maint-1591e3551a74
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, netdev@vger.kernel.org
X-Mailer: b4 0.14.3

This is part of an ongoing effort to assign a section in MAINTAINERS to
header files related to Networking. In this case dcbnl.h

Signed-off-by: Simon Horman <horms@kernel.org>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 0675dbf094ac..2c9b81749c2e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -19572,6 +19572,7 @@ F:	include/linux/sctp.h
 F:	include/linux/seq_file_net.h
 F:	include/linux/skbuff*
 F:	include/net/
+F:	include/uapi/linux/dcbnl.h
 F:	include/uapi/linux/ethtool.h
 F:	include/uapi/linux/genetlink.h
 F:	include/uapi/linux/hsr_netlink.h



