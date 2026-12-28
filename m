Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474478;
	b=pV9L243plsEQ9c3hfC8NtRnq2f03F2RPLZ8i/RyEfmrhZ9Guyd5cWTtWz/YrrKMjcF7I
	 UcgM4yTI2sC8TtBkT5JwNoQqdrrIzQtPbjYIJZxAcgzrs9FOTs7PWxlJQTSlqAEym58O8
	 Y5okblQl6eitoUjCkyieCJdZFxwgc7rD78Khj3eAk8/85tr3IOjlJjccckjJc7QZB/HJc
	 5XVtc4MXrZZgGXT2OEe25IvWa8xd9166WBrtbOhfDofqKYTdaENthaPe1Ne1L5AHssUaR
	 WBCKt0AI9LcsqVQdSU4b9iDW/pnqwuZyqp4veDdg+aGQZ7wp7CT6tthdOTpna29WZfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w2ggP7BCfAY29QJitd2zqNSTekrmP/e71yQR0pl1UtM=;
	b=oH2QiMAToWUHxD87DlpaDE740wd9KOaA9REdmrllLqg1frQp1Ff3kyTzhnsN+TapjLn2
	 6FbBGC++28tizzMeJeSXjFGdxDXMiF2YKBaYMUolblz/IJ395tBzEicyapRhQKve1vq4k
	 UP7dExcuh797S+6VQFCwLSp8q5FJVU964mtndlUfhqZs9vDn7TOHrAVxsUqg5a17bZELR
	 ILZY0btNEz2GTKzQiWcUJf/XmJVZKmVCrbx5im4yLadv8+K9KtpZQCh40c1T/wrhmsEWu
	 UNDeNpSTVifiIR/X3EouzVhmw8VNJ0Zk7pMmllZMkeMeYG/RSeUG4G3yTpTI87Lpa2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ieee.org;
	spf=pass smtp.mailfrom=ieee.org;
	dkim=pass header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=M605OtGp;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 975D7606A683
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 16:14:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 975D7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ieee.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ieee.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=M605OtGp
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5a4df40fd7so183919566b.0
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 08:14:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ieee.org; s=google; t=1798474476; x=1799079276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w2ggP7BCfAY29QJitd2zqNSTekrmP/e71yQR0pl1UtM=;
        b=M605OtGpNl2rPtAN6Z1OoTXDUgheZDkdDiIY3HGolDsDaG4Sl5r8Ejuy1XYxSJVGJN
         XPAJ/AexL7vmnEqCKLYrh8OTMJUKPcydgrwt6M14R4d/TC4+DauWyjUJmJ5jNGqIVZAf
         nPAk5nO30Q3qowFHRvo+QQPPtVYca+xOq2f2I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798474476; x=1799079276;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w2ggP7BCfAY29QJitd2zqNSTekrmP/e71yQR0pl1UtM=;
        b=I11k4u5dWI3aZA/1DdbQcWQ3XMZde/mH2EH4s0BweHVWGPPbJIGyNHMCdHnM59lZEJ
         CwafovPiVmaLktZiNoigwDJf1KMelVZcG2f7iXsDQEZaOvIBcF1hT+WNOnGUtjwaBqCd
         NkM7V3Stin1zAS2kkgIK2vp2RsrrUjRMDOz5A3rXYyFg0jtAQjx9jQz2Yp4RuXwCZz3g
         nGl2+D2FMCy7tIR5xoAgveMsk/EViHDBggkSF3zkoHmHtz3PiwvSd+977fwEIhhCvJAL
         8kqb4viKKE08VILk+soOZC9HSiE22HKGkYihwzvht2hyhUIIdvvhxQhrAAjctx4Gh/+U
         c71A==
X-Forwarded-Encrypted: i=1; AL+hErF+flsRjcbxGa9K+IvO53Nbania7lMExDmGCYXoHnOWgn8C2CXd/HPnIcUrmIiPw/L/upFxUes=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLwEaIAxbFm1MoVPIT1Jol5zDs2+wmDloSd0ErlDaeNZcgeyFC
	DpK4Wu2a27IBs9vDlE8K8W07dZUWEW4ZkVgGeItmJ7zVDXZncn5f85wa7jpkJnQvuQ==
X-Gm-Gg: AZFdTZd37N6GUbJg0LKP4f3qCRRlwP6j6KCRg1CXlwJjfK866S3414DtSHVbsKYHmol
	z0yKGEqcucRFnnsuxFXTGTiPUIBvgI4c6bt/CyAvPkoeW424eF7srhppwDDIVCcd7Zsjcd98MzC
	ItXh9t2kZ0WR16IHR7QZywFo/VaddrmB9mM/ObGSAkFHiOXS9cV3XAOd+vQ2XicOR3mrPz8ZR5l
	MTi1scI57kzxg8Li9lrms5ptudIbScHIS3W6Nw5F3WurPqAdHzC1x/2pnVJbO/Eb5jwWemcYyTu
	fCaQgEoNlfdstt1kH3Z+c7KnxdtrIYn/nbiaC181Owanzs7d3vtP/+y4Ox/95q9bsbhQGryeG1l
	UpbpDgiuB9P/Q228i11cetWSZ47WlMuYUO5mFcpL5h4dWTkXhoakjxUaveOYc50MWMXSY2QuneQ
	SItQQEsO0CZ/rgJm2CrVqqcl3q7Lk12rGzXGNDEetk0Coewmt3HhFvE3OcE6tlk6gJlB5ErRCHR
	6Srx00eE0sIkCjrL5NjG0TPoaRsCH3ReqW3pJ0KUKuhNwyLDcZdHV+4O/S27TR2WML8t7evPbhP
	U8X5vnEfKizjf2jmOcwuc6B7CLw1rUKcaC4xgUT0H0T7pLvRQkKPk0610U+E7IrUE8teoy0FFof
	PwocjiVnLYx0LaOjjhBmNyI90QAOc0l0ExofZ6BQnYW3SNsTrdG47eGvLcRKXr7cu4fKl6BqYeF
	MyCe4s4pyEO9r5x/jNevITOBJ/wgrD63Vv0aiKY2bkSNYdQ29WtUkSi1FFgmKrqFxl8pGphCqNT
	JF/PcJgr4ct2A==
X-Received: by 2002:a17:907:dab:b0:c51:982e:28be with SMTP id a640c23a62f3a-c59ea815e86mr1156575566b.26.1798474475942;
        Mon, 28 Dec 2026 08:14:35 -0800 (PST)
Received: from localhost.localdomain ([89.174.254.11])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a660d0asm780986866b.83.2026.12.28.08.14.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:14:35 -0800 (PST)
From: Marcin Kowalczyk <m.kowalczyk@ieee.org>
To: intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org
Cc: anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com,
	jacob.e.keller@intel.com,
	dima.ruinskiy@intel.com,
	aleksander.lobakin@intel.com,
	maciej.fijalkowski@intel.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Subject: [PATCH iwl-net] e1000e: avoid counting linear payload multiple times in TSO
Date: Mon, 28 Dec 2026 11:14:13 -0500
Message-ID: <20261228161413.123373-1-m.kowalczyk@ieee.org>
X-Mailer: git-send-email 2.47.3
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

e1000_tx_map() adds skb_headlen(skb) for each extra TSO segment.
The linear head can contain payload, even when it initially holds
only headers, since the 82571/2/3 workaround can pull in four bytes.
Counting that payload again inflates the TX byte total used by
e1000_update_itr().

For example, consider four segments with 1440 bytes of payload and
54 bytes of headers each. With 1440 payload bytes in the linear
head, the driver counts 10296 bytes instead of 5976. For a sample
containing just this skb, that can move the TX interrupt moderation
class from low_latency to bulk_latency.

Start with skb->len, which already includes all the payload and one
set of headers. Add skb_tcp_all_headers(skb) for each extra segment.
Read the TCP header before mapping the data for DMA. Keep the full
length for accounting since the u8 length used for TSO setup would
truncate headers longer than 255 bytes.

Tested on an emulated e1000e on the net tree under x86-64 QEMU,
comparing the byte count at TX completion with the sum of the
frame lengths on the virtual link, excluding FCS. The IPv4 case
above went from 10296 to 5976 bytes. A TCPv6 socket sending 4000
bytes in four segments with 254-byte headers went from 5028 to
5016 bytes. With 258-byte headers the count stayed at 5032 bytes.
Compile-tested on x86-64 with W=1 (allyesconfig and allmodconfig).
No physical NIC was tested. Found by comparing the e1000 and e1000e
TX paths. I used test-only kernel hooks to trace TX completion in QEMU.
A custom KUnit test generated the IPv4 skb. The two IPv6 cases
above used TCPv6 sockets. No fault injection was needed.

Codex helped diagnose the counter discrepancy and cross-check the
patch and test harness.

Fixes: bc7f75fa9788 ("[E1000E]: New pci-express e1000 driver (currently for ICH9 devices only)")
Cc: stable@vger.kernel.org
Signed-off-by: Marcin Kowalczyk <m.kowalczyk@ieee.org>
---
 drivers/net/ethernet/intel/e1000e/netdev.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 6f85dab5c55c..3615dfa00636 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -5605,6 +5605,12 @@ static int e1000_tx_map(struct e1000_ring *tx_ring, struct sk_buff *skb,
 	unsigned int offset = 0, size, count = 0, i;
 	unsigned int f, bytecount, segs;
 
+	segs = skb_shinfo(skb)->gso_segs ?: 1;
+	bytecount = skb->len;
+	/* The linear head can contain payload. Only the headers repeat. */
+	if (segs > 1 && skb_is_gso(skb))
+		bytecount += (segs - 1) * skb_tcp_all_headers(skb);
+
 	i = tx_ring->next_to_use;
 
 	while (len) {
@@ -5662,10 +5668,6 @@ static int e1000_tx_map(struct e1000_ring *tx_ring, struct sk_buff *skb,
 		}
 	}
 
-	segs = skb_shinfo(skb)->gso_segs ? : 1;
-	/* multiply data chunks by size of headers */
-	bytecount = ((segs - 1) * skb_headlen(skb)) + skb->len;
-
 	tx_ring->buffer_info[i].skb = skb;
 	tx_ring->buffer_info[i].segs = segs;
 	tx_ring->buffer_info[i].bytecount = bytecount;

base-commit: 8092f60a2062c617212ef365fc78259a89286a02
