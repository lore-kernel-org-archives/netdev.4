Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076532;
	b=aMctfZN+esAL+oNdv85pgsBrtOxB5WfO1fsCISkponiGqUq0x6FyD5NxtyQpagVQVd3h
	 vflKKewiRTu9ekWNAURDbA8bT1RC4TzlpiBvxf2ui+ppQYXAtFlGb6kciKb6KrCDnQyQg
	 gjdz4kX9Du9CV9KLQWvhq1qWqBgPU5lSEivayxyt1Wz9iHrlAZ9sHk0Hqnml9Rnkjv8Ur
	 m3J4Tu7HUQbZGwEchT2E8kwbwbYawRfJIo5B30DbqWsKetWP7r2zb+VtL5DnvzFlx5amP
	 X0gVB96j1Ts5MBNbnpXVC0wzmGXzBCaATTFokdOeBebzIHCxIvgB1atmnYixk0BvjIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q7yURq3LKyEl6ahXDvGflYBbKxiKnDcz+BzwFJqP5fA=;
	b=2wby5ssg3AcSSqU0y9zmBczcIf8oVmGWChnQpB+V0jn6DTrJhg/akl9LF2L8+OoZrmtY
	 XefN/me2o+LrStlHv7xfD4mIZmzMTCin27HbR4teIHMB4RDjZ4jdia3BhUQqcBSmvWqH8
	 zHJ9XpMiDEgxZXvLlmJxkZNoc9G5QFton7vjXDhgvErfwN1FbdNhcl4klY/Z64xKL11Ap
	 Gs1ZytBEaHLYxW46SBrZSsyHnvVkO/yV5nYEs3rtrzj9GYhNOL7JlGewVTaaJ9BKidCmd
	 ++t4o6kugryKbju4X8dZXcKSJYBq0c0UhyyHZnY7MX4wLh46NvKN0UZ63Ppf9LXZv5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JEXcL31R;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2491606A33C
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 01:42:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2491606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JEXcL31R
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a3c08d6928so2755426c88.0
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 17:42:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798076531; x=1798681331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q7yURq3LKyEl6ahXDvGflYBbKxiKnDcz+BzwFJqP5fA=;
        b=JEXcL31RHXzc7bDLFVKvHWiWE4QgFpb8WDiYj8md+n7p7S8h9y5bB42BJAcho/DryX
         cUTglbli2lKWBPwG79nEQcOlszrJXPQfKtikeq9YHjULH+nCdaOrpoeWc7NDlRC0ovwC
         9w02kSr0j+fzxHLtZAdqmA7KDc+XvDew/I886/CXxk7OZKdW5TwgWSr0Gzx1NnVochVq
         YTlaxHctvWrELhMt7VjPDchwvV3pqUsImKoo3nSvu/gOGLUtRf2bI7sgh4JbHgs0Nl4q
         jqb7OS1TKRSkbYMTEl3z45eM4tAgLBxMqyw8EWLLLiuBgHFEQgo1Fyv8xxGvvXQFUiGT
         eOMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076531; x=1798681331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q7yURq3LKyEl6ahXDvGflYBbKxiKnDcz+BzwFJqP5fA=;
        b=2FT4qqXaEPfM4HgHLq00GdvT6782BwTWFyPspp0U0gQJXhCXqUpeiNiZFOfb3pPnMn
         gjnh2NHuEdWodzN2ctudgXktSIJZ/vhizWRvd0FY13p4xdDFFka1gcuzJadPB6EtMO3q
         HmTMtAQ7/m+5Rgt+Ef4UD3V6DdsrP73dxIzT4Sf+w0qqfMfYDfpmGTYVI+it4XdskHup
         xLooNGqP2bPeNxPc6jieiFjs36OULFowf1uNmqsvy+GXtJY7rY3RamZTiwp4kG/oGTfJ
         BXx/nv8ZN5kXLWKUBCdocsFjZJOxesFSBaY5oPCrBlQ7RZQWquB0clAPzGcdxo1o04h6
         4caw==
X-Gm-Message-State: AB4q+uEG3C2RycS+m0pp3KTBSa9NSmIX407AsEzylGpDYZ4XZk0xLL0B
	cJaFMCC3abZZHcvsW5FD1lxaq0Dy0A01KTcUoMmbEeZqvQ0r19QcqUn91HoYReJ4//Q=
X-Gm-Gg: AZFdTZcsa9JYm7L9mbFEM12jEFdV486MRalWGm/ifRtgGjpZVaG4IbnaC6dFKxX8Kga
	lzulKPHFXQmbWXm7MqyOrhJRe1uldT4Xc+aEQFCUTNZt2/soaGNYCbMGYMTpO1JZ979hGdGW0wC
	HJNAaB+iaZkxDwfqs0Lnh9Vf+TUC99KVruTx83VPPDGKuY++MDfiGbOBQjzjekJJ22ipdcb7wUj
	oqsZBJdn8vlVTM4bz8MMLreFtsNFgMTQrAAWZbBtMTTr7QdUja6otnKkUhpJps67ptl4euObUAd
	GsL9aMa5nOXqM0dUElgHBac8O4Bi073uG631qsrhlQon4mRP28IepAwKjYF9TUY9cGSEPhxRM0B
	DnEJ891SCQKqKYGK81q/u0NncMsisuTiqq23P/8cOetCXgK55V0+1nm9yz2Z6dZIQFPXJtZZZmN
	VUAKK//jRhPEvIY4VksjMjvPib0K/lCFf0l/L1SUTIRvvRlLc+aVh84nEyURThMtchXcO/p29Jm
	QKu3VL+HQhLqN72XcUMhsYj2QD85oLL7vBCNLQCZ7QVBdB2MPwLz9Aq0E4tMIHfKEefaONzaFcn
	qLNfCtoi6XxFHAM8rlKtfWoCx8wTbMhjlp3zbo0sAzpVsIitONv+Lmlsxm+Cyi0zgjsRmfrZoBl
	gSUo1n4TL6NMzwrNdNPCYi2mIxwm6lwz2MwfLq+/4
X-Received: by 2002:a05:701a:cc94:20b0:1b7:8093:dd0b with SMTP id a92af1059eb24-1c9b2109cbamr5990954c88.1.1798076530990;
        Wed, 23 Dec 2026 17:42:10 -0800 (PST)
Received: from vps-3062.localdomain ([103.72.56.236])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm43914338c88.9.2026.12.23.17.42.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:42:10 -0800 (PST)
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
Subject: [PATCH net 2/2] virtio_net: whitelist the vq index in device-stats reply records
Date: Thu, 24 Dec 2026 08:42:00 +0700
Message-Id: <1386b2c790650136ff995bccb2d2ef49970d6d6e.1798075773.git.quynhanhhh75@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <861d40964ccb42293ddbb2e2396cd011e311652d.1798075773.git.quynhanhhh75@gmail.com>
References: <861d40964ccb42293ddbb2e2396cd011e311652d.1798075773.git.quynhanhhh75@gmail.com>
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

hdr->vq_index of a device-stats reply record is not checked against the
vqs the driver asked statistics for. vq_type() maps every even qid to an
RX queue and every odd qid to a TX queue without any bound by
curr_queue_pairs, and virtnet_fill_stats() then uses qid / 2 as the
queue slot in the output buffer:

	offset += num_cq + num_rx * vi->curr_queue_pairs +
		  num_tx * (qid / 2);
	...
	ctx->data[offset + i] = le64_to_cpu(*v);

The output buffer is sized from the requested statistics
(get_sset_count()), so a backend returning a record with a large
vq_index makes the driver write 64-bit values read back from the reply
far past the end of the ethtool stats buffer. With all device stat
classes negotiated and curr_queue_pairs = 2, the first write lands up
to ~3.0 MB beyond a 568-byte allocation; both the offset (vq_index up
to 0xffff) and the value are fully device-controlled. An unprivileged
guest user triggers it with "ethtool -S".

Only accept records for vqs the driver actually requested: 0 ..
2 * curr_queue_pairs - 1, plus the control vq (max_queue_pairs * 2)
when control-queue statistics were requested. Records for anything else
end the parse, the same way a malformed record is handled by the
previous patch.

Cc: stable@vger.kernel.org
Fixes: 941168f8b40e ("virtio_net: support device stats")
Signed-off-by: Quynh Anh <quynhanhhh75@gmail.com>
---
 drivers/net/virtio_net.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index b2bf34a..9692950 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -5068,6 +5068,20 @@ static int __virtnet_get_hw_stats(struct virtnet_info *vi,
 			break;
 
 		qid = le16_to_cpu(hdr->vq_index);
+
+		/* Ignore records for vqs we did not ask statistics for.
+		 * vq_type() maps every even qid to an RX queue and every odd
+		 * qid to a TX queue without any bound by curr_queue_pairs,
+		 * and virtnet_fill_stats() uses qid / 2 as the queue slot, so
+		 * an unvalidated vq_index writes device-controlled values past
+		 * the end of the output buffer, which is sized from the
+		 * requested statistics.
+		 */
+		if (qid >= vi->curr_queue_pairs * 2 &&
+		    !(ctx->bitmap[VIRTNET_Q_TYPE_CQ] &&
+		      qid == vi->max_queue_pairs * 2))
+			break;
+
 		virtnet_fill_stats(vi, qid, ctx, p, false, hdr->type);
 	}
 
-- 
2.47.3

