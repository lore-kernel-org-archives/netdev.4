Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076529;
	b=uOW1cNLteI1Af2SghKNdEc5409aTXY9MBoIqCB5yt6a87Q1iokRuntlzv1LiZyrtZZr5
	 eB1QwuZRO1DzH7WEgRuOZFUDwtYLA4/oj2c0eyvMuUe/ryI0b0UPLQm/IQRw8eFdGnMdj
	 1DIRnIDk6BuQ92VEDKM+SMwFG5TENgBRpeR96BHoeVnuMgs2sMVfYj2G6FTlJC41QVwzk
	 CezR0VikqoEHBIHnevrhtQYVs2ZahFN/itvFTmmOojVkHjVLE6SUhhMJRTTUAc8ABEiXw
	 9GAtHagozoSK/ca4G1Q4PwXeqhIQL4YUYJWL7FCMe0ttVpPtN0KHueB6JBfK5uGSYEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q1qwUAZxWUtRPVVjVuPq6chTA3dkU0JStn1K86dvgIE=;
	b=kOlp6C9nzoqzqILtf1y4MdMKn+FefwJnvHjZcEkOSCcMHaOBwQB+f0m8MM/vWrwe3y24
	 5lTz17KOJces0iZ1LMQoH1H6/jzGkNCALNhfVbCQCgVftkYM8OwLL/EmNlbZoWQdK+Hxh
	 ZMutnraxZqrbOSoUfQmgkeYGoH9yR01tfoh38oBCavt/Mk8T5fTzb6Pcnbd/KLOXSF2CD
	 shLe0pNF+gcstCrZOSbi7kzfKhbwh+B0KSJPqw0Kj8cnxtvNMCauCAuJPWtvj72fv4NfV
	 ozbXukOHBNwfk2i+bF9e7A0ELG5aElOPDU/5TYjY4ZyZzz++3lrbygNsuL5W7QQFNFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zapcw60t;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D8A606A31F
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 01:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20D8A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zapcw60t
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1aefd1bf74aso2182457c88.1
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 17:42:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798076527; x=1798681327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q1qwUAZxWUtRPVVjVuPq6chTA3dkU0JStn1K86dvgIE=;
        b=zapcw60tAW7RYwWuQug4GnDuWFAM2QzNECRd+VtSg0WVsBIENOlqnDe3x0zNtd74c8
         Fd8mSoBDoMBZtnIQLxFLRGZweLMJ/J8Bqht2GFTyKAZ9poyp+eGMyrVRsFpwIO5BSFn8
         +HszeOjKhuXMNI8LO7lmHo25L8E012q4W5p+dt0bQw5Mc6NYwQB0CjBU43YwN4394ts8
         otGfaNcTl/VadEEB/LQXPAg9HeIhlZzzfVr2/sn0suE3pELaq0tlvvSfYK+i0CPVfJSq
         rEBw3dDWHkWiEmqk7jigFsdeeZmg1YNO56GVJael0VCuxnBHBCSqOCh2k+hejXt60omC
         XVQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076527; x=1798681327;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q1qwUAZxWUtRPVVjVuPq6chTA3dkU0JStn1K86dvgIE=;
        b=zFC2OtM75RvoLBWn2qoeo1nO0xgmZ02ySumYS/ofxtM/QA4ny45VZoDFSG30V21vQ8
         8IuFC873UvBicbeF2TB9w31C5DgCoMVPLc7uUCXipXxTt3i6neAQA93RlCLvq3JilMCo
         O7jl23U57Uw9PbuswJejoVcLxLPnxpZbtrveOyfzvY01OQg1azTipa9FOktOgYpRrIsB
         P4ynja4xjmbcWrCZ2XqTO7AuS/fZnyDHHxgnK9ZTX4Y3c4RTUpxOhu59slJo9FBySH9O
         +emjaPpnKPRC0lAkOTQt3f6zLAcC9ZoTCEZNh3V71V9rBNIJz4IBsdALA9OEZpxAGRbh
         UoQw==
X-Gm-Message-State: AB4q+uFBjS8a2qGJRiMucs2DaDoh0QZaPNHUDYAY5uSDoziVs5F+S3RI
	zxTAfZuDGZmthRE4dhcvlh80a7krxZC7EMYaesLN+e4e4TiUFq1NnBCEKpTC0n8Z4ZE=
X-Gm-Gg: AZFdTZfV1gIIXpa2w1u3kK1TcFGkHIF0NXual77HG4FxSCCxqNr+8QpYqRynsBeHxpg
	2d6K3per8hFaz/CuvfRQI92l4yvgTiGw6i60Gy8Xe5/C5WYzj71taWFmSUbdv0ZaTNFPTRwGv20
	jxYW8n1fcL8Bw7MScB/GL+0nTdmk/CQBKiGTgqSTjgoJtD2FJ7gn5RkIpB5scsUQhOILg+HAHMD
	SzTXV4eD2SwfTykTzLsCN/p3de2fswTzP9dP/6iye+cwPxRnrZHoP9QqN0nR4HOpy3WfGLY/Qe3
	jpgfCI6O5UhQ6jvpuOhdN007k0qlVNzRqK1YQcUeia81oBRNct9+wOuim0kOtRnqJ9jSZeuvtoa
	U9PIvq3EoXCqYEBpKWNJeUojJXQpGt3dfXdZfifo4JLRtdZphP5yNNpN70mRGE5Qa/Rh+tHg6hY
	0He7xLN014ad2uNlx1Z+78pNjlT6y69jq09RyEjm3+34LqoiPvcro53MoYNBc74UJ1FnYTABSFK
	XNEiAcKqOH5gkrtVNg6fgerMO00TdnK0AtXfkY6dzTDrIGSGFDacY/gIHSRadrsFjugxuEhlaKU
	a6VaGUNcamz18Wic1VWHU7+wYcWwqN5iDNFS11ORYE2jvUJN/hrLwsuzjYpl8xQ1KNpiHS0KdqI
	2y/NwgefdzsSRzoYK7YCBo07r+8orQTCIHMKXZEVM
X-Received: by 2002:a05:7022:b14e:20b0:1c4:8fe5:2f1e with SMTP id a92af1059eb24-1c9ba53fb8amr6752449c88.6.1798076527083;
        Wed, 23 Dec 2026 17:42:07 -0800 (PST)
Received: from vps-3062.localdomain ([103.72.56.236])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm43914338c88.9.2026.12.23.17.42.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:42:06 -0800 (PST)
From: Quynh Anh <quynhanhhh75@gmail.com>
To: netdev@vger.kernel.org
Cc: virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mst@redhat.com,
	jasowang@redhat.com,
	xuanzhuo@linux.alibaba.com,
	eperezma@redhat.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	gregkh@linuxfoundation.org
Subject: [PATCH net 1/2] virtio_net: validate the device-stats reply before parsing it
Date: Thu, 24 Dec 2026 08:41:59 +0700
Message-Id: <861d40964ccb42293ddbb2e2396cd011e311652d.1798075773.git.quynhanhhh75@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261223083546.248970-1-quynhanhhh75@gmail.com>
References: <20261223083546.248970-1-quynhanhhh75@gmail.com>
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

The reply to VIRTIO_NET_CTRL_STATS_GET comes straight from the virtio
backend (QEMU, a vhost-user application, a VDUSE daemon, ...): a
malicious or compromised device controls every byte of the reply
buffer, and __virtnet_get_hw_stats() walks it without any validation:

	for (p = reply; p - reply < res_size; p += le16_to_cpu(hdr->size)) {
		hdr = p;
		qid = le16_to_cpu(hdr->vq_index);
		virtnet_fill_stats(vi, qid, ctx, p, false, hdr->type);
	}

hdr->size is used as the loop stride. A backend returning a record with
size == 0 makes p never advance, so an unprivileged user running
"ethtool -S" spins the CPU inside this loop forever (soft lockup).

The parsing also reads past the reply buffer. A stride smaller than the
record header desynchronizes the walk and later iterations interpret
arbitrary reply bytes as a record header, possibly past the end of the
buffer. A record can also declare a type whose stats fields are read at
fixed offsets from the record start while hdr->size covers fewer bytes,
which reads past the end of the reply buffer when the record sits at
its end.

The reply buffer itself is kmalloc()ed and the device can leave part of
it unwritten: the parse then consumes uninitialized kernel heap bytes
and hands them to userspace through the ethtool stats output (info
leak).

Validate every record before it is used: the header must fit inside the
reply buffer, the stride must cover at least the header, the record
must end inside the reply buffer, and a record whose type is known must
cover the size of that stats struct, which is the size the driver
itself allocates for the record in virtnet_get_hw_stats(). Any
violation ends the parse: the statistics are simply incomplete, which
is how a short reply is already treated elsewhere. Allocate the reply
buffer with kzalloc() so records can never expose uninitialized memory.

This fixes the DoS, the out-of-bounds reads and the info leak. The
out-of-bounds WRITE reachable through an unvalidated vq_index is
addressed by the next patch.

Cc: stable@vger.kernel.org
Fixes: 941168f8b40e ("virtio_net: support device stats")
Signed-off-by: Quynh Anh <quynhanhhh75@gmail.com>
---
 drivers/net/virtio_net.c | 53 +++++++++++++++++++++++++++++++++++++++-
 1 file changed, 52 insertions(+), 1 deletion(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 1cd64f9..b2bf34a 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -4993,6 +4993,32 @@ drv_stats:
 	}
 }
 
+static size_t virtnet_stats_reply_size(u8 type)
+{
+	switch (type) {
+	case VIRTIO_NET_STATS_TYPE_REPLY_CVQ:
+		return sizeof(struct virtio_net_stats_cvq);
+	case VIRTIO_NET_STATS_TYPE_REPLY_RX_BASIC:
+		return sizeof(struct virtio_net_stats_rx_basic);
+	case VIRTIO_NET_STATS_TYPE_REPLY_RX_CSUM:
+		return sizeof(struct virtio_net_stats_rx_csum);
+	case VIRTIO_NET_STATS_TYPE_REPLY_RX_GSO:
+		return sizeof(struct virtio_net_stats_rx_gso);
+	case VIRTIO_NET_STATS_TYPE_REPLY_RX_SPEED:
+		return sizeof(struct virtio_net_stats_rx_speed);
+	case VIRTIO_NET_STATS_TYPE_REPLY_TX_BASIC:
+		return sizeof(struct virtio_net_stats_tx_basic);
+	case VIRTIO_NET_STATS_TYPE_REPLY_TX_CSUM:
+		return sizeof(struct virtio_net_stats_tx_csum);
+	case VIRTIO_NET_STATS_TYPE_REPLY_TX_GSO:
+		return sizeof(struct virtio_net_stats_tx_gso);
+	case VIRTIO_NET_STATS_TYPE_REPLY_TX_SPEED:
+		return sizeof(struct virtio_net_stats_tx_speed);
+	default:
+		return 0;
+	}
+}
+
 static int __virtnet_get_hw_stats(struct virtnet_info *vi,
 				  struct virtnet_stats_ctx *ctx,
 				  struct virtio_net_ctrl_queue_stats *req,
@@ -5015,7 +5041,32 @@ static int __virtnet_get_hw_stats(struct virtnet_info *vi,
 		return ok;
 
 	for (p = reply; p - reply < res_size; p += le16_to_cpu(hdr->size)) {
+		unsigned int size;
+
 		hdr = p;
+
+		/* The reply records come straight from the (untrusted) device.
+		 * A record must contain at least the header and must end inside
+		 * the reply buffer: hdr->size is the loop stride, so a stride
+		 * of zero (or a truncated header) never advances p and spins
+		 * the loop forever.
+		 */
+		if ((size_t)(res_size - (p - reply)) < sizeof(*hdr))
+			break;
+
+		size = le16_to_cpu(hdr->size);
+		if (size < sizeof(*hdr) ||
+		    (size_t)(p - reply) + size > (size_t)res_size)
+			break;
+
+		/* The stats fields of a record are read at fixed offsets from
+		 * the record start, so the record must cover the size of the
+		 * stats struct its type refers to, or the reads go past the
+		 * end of the reply buffer.
+		 */
+		if (virtnet_stats_reply_size(hdr->type) > size)
+			break;
+
 		qid = le16_to_cpu(hdr->vq_index);
 		virtnet_fill_stats(vi, qid, ctx, p, false, hdr->type);
 	}
@@ -5083,7 +5134,7 @@ static int virtnet_get_hw_stats(struct virtnet_info *vi,
 	if (!req)
 		return -ENOMEM;
 
-	reply = kmalloc(res_size, GFP_KERNEL);
+	reply = kzalloc(res_size, GFP_KERNEL);
 	if (!reply) {
 		kfree(req);
 		return -ENOMEM;
-- 
2.47.3

