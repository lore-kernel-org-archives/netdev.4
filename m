Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746878;
	b=f1fTJoTcaX9U/HD4igohpddwKCEM7phb/42My+IsxkV1E5s7uufRgXTgW3zKC0HXh0Zm
	 E+mJrX3ioX3xLqZMoZUm/NagsnRlyB8s8Nsx6do43MoiZpfgvo4zXTlb+bGiB6MHKIRV3
	 Xml6DVtZdlF8/DuT8hW+PIN0zDlk1d1abl/fGBg6R+C2MZ9LV0zdTUL7ZVjVP5UyACBjW
	 py5E0V3QXBcfZ3lgnhthoFelJ02XiW1DQlb3mNFilBFDbnW/JeKqU9wrjzQHX9c4cv2MM
	 4uC110a2tsNnA58Nn+bGiJNuddLfiNcdQYRsYSF5fBZ913E7tz05ioR8E/FoIr8idkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=anGDTak+PgNqsx48XK13LOtFXqVvIgfxXsde9Gf8Z0g=;
	b=SfXgZPINWUcA7/KORKotks1a3eWu7RdNeM2fzbQP9iDAN57u18L5Yit+mGij0G9Zdlwb
	 YdlMXvObRTMOpAB+moebXfQefmld966a85CKpMZMilXCC6wU/UnRoWSNs+cvuaFQaJjbI
	 9N40CMcdJtnosyKwlSxSrJBobcHwc1PL2/XnLSP2zqqwo2ABk6aeE9cUG6RATkKXzmLKy
	 b0hetyb+I/r+YsF2Vl+Lp2ETyb58A8twjDkplcAdbMEN+3kmunKs+quifZHp4BbW27YRw
	 Iob+qssfjQS7WaaWrGvqNE+AF30PT2uClywExERvYZLBZKfp4K1tZFhBWICzTIxx16Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZFiOL8s3;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D807A606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 19:54:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D807A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZFiOL8s3
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f13c94e364so3761078f8f.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 11:54:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798746876; x=1799351676; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=anGDTak+PgNqsx48XK13LOtFXqVvIgfxXsde9Gf8Z0g=;
        b=ZFiOL8s34HK6qb/23Pzz9ud8HThraeLY8TAdA6eazNHkdFjZuivTxL6Dvfr2QcRy2J
         AkwZxjYikvVgo+sXRs1JcoW8SU3guE5vc8LdHmqIwgbD6bG8fu5wJsZrkbMxyVYv3sU2
         HVo1SXohkRZDhD5ylUv0SdwPSlZ6XC2Z5s6wWOt8n21IqNnB1QHgKpFMhLGqtZv4BMRM
         vuow86RZ7oUf9Oxz1Rh3B9AHWfq8ugUQJjuI5O9sSRrApiiAf0uVKxx1IDNVQ5Y8hVpX
         MFgR2hA2wCtBhdoUDka+cT+c2JrWojpSwpTfDicN5MBKJfgXMd/Gbf1I/AHIpPSzVBdK
         zRUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798746876; x=1799351676;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=anGDTak+PgNqsx48XK13LOtFXqVvIgfxXsde9Gf8Z0g=;
        b=zQHshP3xN33Upy3k4QgOM+ZREKfJNcSmTQpKvvo1XEkcN0X4H5o90KRlsRAVWXjc7F
         bYseYw2l0xiQtPyyy+BfTuoBUR6kvcDCW9tb+Nt6KaAD3pPJgAL5Tv3Rr/QJgFWk9MH6
         Fx9AkJuSygflMOFUHEw/GGIgr60wL6mdnn4n1SZQHckmFO+KBGgs5ZBgVyoBj0JSya06
         HIGI0sLnmxT90xvG5uuoZX/znC2yBY/qJAHE+dw8VH1GGf4uH8rYm2xoIYoZ9RWHxp0S
         sXZHfpHfaHn3n71I2S7NG005L7sbV9pT08OaT+ulxcyTjCW0DSaZMrZ3dyvIdh0gCMQw
         lHLg==
X-Forwarded-Encrypted: i=1; AL+hErHvo8LFKYjFEUIgOFETFu4yHtrI0lWA4fgJqPOKLf0jT6zjNaXFEBMnESMVxwJUfBhGJaeWLtw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnNaKZHDDtcjZhWXwuLdCx5BMvkcYHJ8h8FbJNNJhd/B/QiNa8
	Hhr/qltLLxq1geKNKgLFFMIfaQxaC6RM5RDZGeW44aYZBSzPi1mbvr8r
X-Gm-Gg: AZFdTZct8u1Y6iCLv5p5FHJko1W5V5KKaU0kMtUfFa3tMEp0z2QAmBfdOBxHqRQ5swN
	uEYXJpTUyOVGMTQhptLmciSlIF+sV+Xj2xOJywbhPrVQ+3YTIJ7VAIRiNfVVzxafQwYUFY6YGq/
	P0/hRXAjctq9/Kjol65smNSxQ+elDDASy2rtBuJAebpr/td9qqW2RWQjmgXDkUiNLrJ/WKazZs9
	+ggA1t3jXFfXe+qly0dB2xzlk8gWnPI2PAnqToriWJ9brvLFpFUez/AACfm+GL1Xvzy5wBToo43
	uz/Qe4ugnwCQQp/Ln+MrEQsCVjprQUQyCs1233wRIB1QEaxVQVajfjTLGveyaSUMdqWdcvi89qw
	RPqxXN/8o+BXEo9izcF3jEuR/qnv/3oWOVp3fQ8yF/XixUrbYe/ZikSaVfDMWA62wnn9DuBvut1
	6Jem4QctWbugahbd/EKQbSZS3JoCDEv+Ii9PVmjOtQ9NrY2C20nYuC/y3/2AzTB25kL6JhaDSjj
	cGoekbmJlqrbZRrSzezDJdrdRNx/0Mx+yAjsE56bYyKLevPz3idDj8l2x5cFuM8mGIGuVSzamzm
	dhrBfWjwN1owilEJZpVVMuXMEMh4aX4SvhR6a9i8yigz5WX/
X-Received: by 2002:a05:6000:288c:b0:4f1:5aa3:fa82 with SMTP id ffacd0b85a97d-4f15aa3fc28mr31952423f8f.7.1798746876021;
        Thu, 31 Dec 2026 11:54:36 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm62134010f8f.13.2026.12.31.11.54.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:54:35 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>
Cc: stable@vger.kernel.org,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Andrew Melnychenko <andrew@daynix.com>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	Dust Li <dust.li@linux.alibaba.com>
Subject: [PATCH net v3 2/3] virtio_net: release the XDP queues on suspend
Date: Thu, 31 Dec 2026 22:51:53 +0300
Message-ID: <20261231195354.463712-3-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231195354.463712-1-omermetekaya0@gmail.com>
References: <20261231195354.463712-1-omermetekaya0@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

virtnet_freeze() drops the XDP programs but keeps xdp_queue_pairs,
xdp_enabled and the XDP queues in curr_queue_pairs. After resume, ethtool
can set the number of queues again because no program is loaded, and
xdp_queue_pairs then covers regular send queues. They are not cleaned from
NAPI and stall. When XDP is attached again, the next patch would also make
it use them without the tx lock.

Give the XDP queues back together with the programs.

Found by Sashiko. Tested in QEMU with 2 CPUs: attach XDP, suspend with
pm_test=devices, resume, "ethtool -L eth0 combined 2", attach XDP again
and send traffic. The netdev watchdog fires without this patch and stays
quiet with it.

Fixes: 672aafd5d88a ("virtio_net: add dedicated XDP transmit queues")
Cc: stable@vger.kernel.org
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
New in v3.

 drivers/net/virtio_net.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index cca422128a..c7341a817c 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -7315,6 +7315,14 @@ static __maybe_unused int virtnet_freeze(struct virtio_device *vdev)
 	virtnet_freeze_down(vdev);
 	remove_vq_common(vi);
 
+	/* The XDP programs are gone, so give their queues back */
+	rtnl_lock();
+	vi->curr_queue_pairs -= vi->xdp_queue_pairs;
+	vi->xdp_queue_pairs = 0;
+	vi->xdp_enabled = false;
+	netif_set_real_num_rx_queues(vi->dev, vi->curr_queue_pairs);
+	rtnl_unlock();
+
 	return 0;
 }
 
-- 
2.43.0

