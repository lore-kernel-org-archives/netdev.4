Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356121;
	b=hoURGQWVzzUZKrF5VQ9OgbPkj/o6HblJ4IJTgJIy0VQHYRtgGk4XJjuUu+gOxf72dTeQ
	 VYZ7kfuDhNHpmcJLrs3mPt4/muCoR/N1ivkwTIMd7zSbnBcwWLkXYs7fFyhpRhQDt5TBs
	 v4zGgtpUXv5VEK9iZaHAZbr3bwqgKu00qmSKPeo1SGVHVsR5+WUFnwVed/Unw9H2iWdC4
	 a/SU7lW6u5VQTuWpbqoGDPKI/n8tcUiZiT716ZBtlKHFfW8yiVitj+AEH14IiCzSZ/cvW
	 Ca3O3E5KxaqCwF3gbmmHQVyhAAaNnGRR0YqzLJY+ImKWexn9nVcxDxda5BKKcjzfDbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pEF5h6D+ouUN6wQG0Hh037mjxSbZDvRCTM+QBx0UvCs=;
	b=eNbKYs+Q5Fgo3zzo+3Uy1o1gCQE11txDr9vrwyVLpEsg5NGj8CFEmLDI5W9Ro45Pl1bw
	 KSy3T9bY41kcvASoGZGavUAE5sOkqZPqMiGGhHW1k1d/8mydgDqg2p11shduPYXRdAyPs
	 r5kRC+2bkjz7HRYGW0GJvN0XcVNV1celhsfG2BaQjhuc8K5VCB3bP39Q12Ff7f1nvGJ1F
	 P8j+F8b5NJzLXNk7uWbHSfx6CGDJ1D7RGCgFlqZDeQZ8Dvu7fC1k8ZiftXXkKagiLdg1P
	 uPEjC2U5r7de20zlicQjsXzhTohl7CvcVFLZK2kQvnjA49/v5FQbOQL8fA0VgNs9OxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O6FNS8cT;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E2AA606A32C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 03:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E2AA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O6FNS8cT
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38748027e51so503208eec.0
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 19:48:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796356119; x=1796960919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pEF5h6D+ouUN6wQG0Hh037mjxSbZDvRCTM+QBx0UvCs=;
        b=O6FNS8cTwxh+cCALFy84+D+7H9auC4R9tLYUwZqbeiuiNL7wJ6xQhrNQmAZQjK3VxU
         jb7wUJJDl7BO5yOb5u9QQQJ0Ba0Mr7yxHadI/2a6sJQZeT+UgvmrXYhcIG7DbTgdGfHS
         2Qt3R7I8mtTtvd5tLduNcepJ+UnrhaT7AVf+juVCB/vj5TxTrzZw/OSbDCDt0KW7zj8w
         i4BvcHXganhTIkYgRJRqHKM2nfJWWV6dtwqPTEXmkHNi7NfSZ+6oOdGV+ZekJf+h5/6d
         VnyN2pv8m+NzQOHbeUl0KwOFE85O2ZmHRcAGXzheaTlIFCFAbEfTMZY+qG+nB52+yriS
         cBQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796356119; x=1796960919;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pEF5h6D+ouUN6wQG0Hh037mjxSbZDvRCTM+QBx0UvCs=;
        b=mJvT5SFhy6BoZUmHEAIdxMRzwNtF/Olq+qKRdgZvul5nuC4lL17dLA7UP1vchRx8kB
         vVc0wSHgi9JZS5oEOcCntWXpTyghrh5Dfjoqe9orFnIZZMfQINYi8InvKcz7Ybt+uJq0
         Np8V+OsvlukvYCXn41Tu2j9R31jdDvMZDGsUsBbQnzlJDwl/y04mlrdyD/c2xif5B98Q
         lk2icQ1FmMkj5p3CJUIa1Br4ECTUuOFFcfvRSqg4xOFleePa2jAuUj1OKX4NppMxaS3n
         Xvwff7Cr8HQrv/aAMjOx9c6lBX1yKVFfGVh8qbdKEG7EA3L4HKD1zAjZoTh7iEPgG8mK
         jefQ==
X-Forwarded-Encrypted: i=1; AL+hErHCP9PtJAnXuUkw35PKis3yxzfPLeZMhaF8YfkRq8pC+ZKQ0FpzDBH6TYT+i3yZKBltd2E0nws=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kXkdvfbjJJqE8J51XI0ak8KZ/AtCIncrnao1nR6eb9iOCuE0h
	hNsZ9nCQzfA3Z6bvCzDIKbG8UzAKFsbv/FNrTwMD3RpR5K/0uTelreY=
X-Gm-Gg: AZFdTZdFQd2rnGJlU/pWvBQ2rDEZfdwH24VFjoScZPu2s6mRDIXzhPkwSRfcuD2nUUA
	hbhbpzKL2x0aHJR+E45mNr8KZBXX7pYu85rYUpwLpdiH8aZ5LPMod22/s4Zy8Sk11Ap1CLq0WSV
	OLZtyCbcTSoh7uHuhjA05hchazNgU/5CEUPd1e4dyed41NYvCvnp1omf8uRZwyq5XtyPVERZZk7
	GXMH8CniF6grKqtQ3zkVByGSrjYiT5+EjqWkzAEM0+Fl56ySLs3vVyO35a4wAMVWBJrWEDEtL5i
	bKUbDnb+1REtS1CG65yASaLJgU6OxUzd5yzsmCFxCwBd8DISOD74rRVfLdUtdLyuGmx/XCZl+d+
	VCmj/Wt/1MfsNqVw7cjHUwy5+2WroMRALXyTzwJy+xkAG4mxnB/gB3ueEEjDFG7iNKDy2fOuaiK
	9NFuQA41mwbxTZ7a3HFLyNSOEaOG1jl7UbkBfWXhX4Frc88K/YfpsoJqdWDPJyuGAc752f6gEof
	oNy+5jVeIcWvAyGYeuUY/ioFmDMtosW7Yk/BJnCWwLfGG8KwruLefH/uQmu5jhK6d2xvS8zF9T+
	AI0Fdk3gdrm/dNYMWwvtDVy8
X-Received: by 2002:a05:7022:ea8d:b0:1b5:b312:1a59 with SMTP id a92af1059eb24-1b5d7102095mr913126c88.30.1796356119320;
        Thu, 03 Dec 2026 19:48:39 -0800 (PST)
Received: from localhost ([2a09:bac5:3fa8:16b4::243:63])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642de41sm2862893c88.3.2026.12.03.19.48.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:48:38 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Hui Peng <benquike@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net] net: qrtr: ns: reject BYE from local sockets
Date: Fri,  4 Dec 2026 09:17:27 +0530
Message-ID: <20261204034736.44740-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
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

ctrl_cmd_bye() acts on whichever node sent the BYE. Any local socket,
including an unprivileged one, can send to the name server's control
port, and a local sender's node is the local node. Such a BYE makes the
name server delete every server registered on the local node, announce
DEL_SERVER for each to the other nodes and to local lookups, and free
the local node's record. The services stay unlisted until they register
again.

The other handlers already stop a local sender from acting for anyone
but itself: a local NEW_SERVER or DEL_SERVER applies to the sender's
own port, a local DEL_CLIENT must come from the port being closed, and
DEL_LOOKUP removes only the sender's lookups. A genuine BYE is always
for a remote node: qrtr_endpoint_unregister() sends one for each node
an endpoint carried, and a remote node can send its own. Reject a BYE
from the local node.

Hui Peng reported this with a patch that required a BYE to come from
the control port [1]. As its review noted, a remote BYE can carry the
legacy control port 0xffff as its source, since qrtr_endpoint_post()
maps the legacy value only for the destination port, so that check
could also drop genuine BYEs. Checking for a local sender, as the
review suggested, leaves remote BYEs alone.

It was found again by an AI coding assistant while working on an IPA
fix that involves the same BYE path, and reproduced as an unprivileged
user on a distribution 7.0 kernel: after one socket sends a
QRTR_TYPE_BYE control packet to the local control port, the name server
no longer lists a service registered by another socket, and a lookup
client gets DEL_SERVER for it, while a PING sent the same way changes
nothing. The fix itself is build-tested only (arm64, W=1). The fix and
this message were drafted with an LLM coding assistant and reviewed by
me.

Fixes: 0c2204a4ad71 ("net: qrtr: Migrate nameservice to kernel from userspace")
Reported-by: Hui Peng <benquike@gmail.com>
Closes: https://lore.kernel.org/20260919212850.3240353-1-benquike@gmail.com [1]
Cc: stable@vger.kernel.org
Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
Hui, your patch for this has been at changes-requested since September,
so I picked it up and kept you as Reported-by. This version only rejects
a BYE from a local sender, as the review of your patch suggested, and
leaves its short-packet part alone.

I have a small unprivileged test program that shows the problem and can
send it to the maintainers if it helps.

 net/qrtr/ns.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/qrtr/ns.c b/net/qrtr/ns.c
index 8209573221a5..ab75992224e0 100644
--- a/net/qrtr/ns.c
+++ b/net/qrtr/ns.c
@@ -347,6 +347,10 @@ static int ctrl_cmd_bye(struct sockaddr_qrtr *from)
 	iv.iov_base = &pkt;
 	iv.iov_len = sizeof(pkt);
 
+	/* Only a remote node goes away; a local socket can't say BYE for one */
+	if (from->sq_node == qrtr_ns.local_node)
+		return -EINVAL;
+
 	node = node_get(from->sq_node);
 	if (!node)
 		return 0;

base-commit: c1c39137dcc3134010566ff29a81c93124efa539
-- 
2.43.0

