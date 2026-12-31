Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798726640;
	b=Jhv3NpgiOcusB1CClMIYbbb4MPVy87IcWklyLWpEzk0bDTR8BAQw+9Q/O3cfD10oKhuz
	 Zvph2Fwic6/0P2fSuq25IXfF5Os2iKP3BionlIidyxfo8VBQ31W+HAZsWSsKAuUZObYwW
	 XR5Iyrxak+AWRZeXGyAdPn6irduKKA4cfk64IpL29QNj1G9Y0WDGJcJAeGJKn+pLhdquc
	 yP3WEtootdVYnDF82QMiUFe5OVEawWFLmkZ9EYsdKsYwFyCeF2/BsmZlLKdv2ejRq0tZ7
	 YycqTngSDulsR3Z4ao1j6jMg05jPrCaOpAw7ILvyCh2M35+QqInKe/ZW9x0O80DdLLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798726640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6hC5itd9JbqlgbG9KuWw3d/9jzyxsFM3eKf6J/LR85s=;
	b=yVgQNgRGxQnSzTASdE2NDih47Fa986hEcHx0uNDSq0EsSFnnHRLsjytPw/eHyHUPZjTx
	 IN6hbqfCX3FcS6Tiqce/VqyObcMyuiF8ciTh5+FNrx301ppLyOPdt63LQPbJCAcWGlWbA
	 Ct94QCYrhZJ9oY1lPHn+t4xXv1B42Tt/bpQ4vEOb11YpJEEv1JFQ5+MNp0yCOU86IKSI3
	 0b8HdAxD6tD3Z9oZyoPcjla+UrHTxTI1MeN6VZTwjPHywg0Ms5WjO9cWr9oZN6VVW0Hp4
	 Est3yxrPvapenszTXxPh2HhiXh2FJQjfsVT+Xc1GTQaH4Q2gYGzNVTzUpG8SEVn2Wag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xz7+Rdnb;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EAE5606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 14:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EAE5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xz7+Rdnb
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f13c94e364so3666065f8f.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 06:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798726639; x=1799331439; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6hC5itd9JbqlgbG9KuWw3d/9jzyxsFM3eKf6J/LR85s=;
        b=xz7+Rdnb+I9Npo3nepcqetCuw6vYVhZZsK+y4UkPu1ndec/9kbJ0+JOP6lngNGk7/G
         E/V1glKMLu4Qed8nDz7nZRMheGSJrFexy1AXcj6BPMHhEwVKpL9N42XaLHejnXxYUMeQ
         tQMahi3tQ2nZgJs4FzbFPhbbQvM4xAdcj7XnRgMBISnIqvFn+GEVhCxozsQgQRAqWq5B
         FkUThMzJwvUMXWdCYIOAlqLOufH2tM4I/Eahy3/IilPXizgJ96rb9ZB2rEagjL1GgI3u
         D5oiK9lDbYAin4LVbtk/iDmT7+lSyINHCPhjkW19hkTS1Lqg+tJe5Xs2Tr1xjmXbokr1
         kNuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798726639; x=1799331439;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6hC5itd9JbqlgbG9KuWw3d/9jzyxsFM3eKf6J/LR85s=;
        b=GRtsJB1ds46p15kE55XFHoZgsPWFncN4RSUual6gqEnpXUUIcXAwgaYNS3u/FgGi3Y
         HdT+APWCGC0mVZaOD+5fh4ZzlQn2M+owtd5QJ82XUN18CzCayu/94HTGOBa0hDNZ1jfI
         vP+6Y1q8ez1D2e/hWcLvi56xOm8+ELIDJsf6suwa25fqYUdgiOX+w02BHfetqlg9TYAq
         rnnYDdC9hqd8Lh31YWVDW5XGqIpFDGOgpuiL9h0MgZ6Zeu/z4WY4/0UVBvakBwcNXKyL
         LD0miom5DWoBBxa6HZkLPvFN92MrV0e4rrP20quaLX3yEa6dngvt1H+qHHm1rwuFC3e3
         ej7A==
X-Forwarded-Encrypted: i=1; AL+hErGPj27T1HuQjQ2rPbFXHBT4UVhkZgaL6gOfkePKhOjn4EH8JXXCeGNh7rSM2fZ1g2onEbG/3cU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG360ptoxRk1raufmiF54bGVM0nyh1XSDikOFcRviohbz4ogC93
	1L3nQRyI8ozlplZYY12TzHOWOxymDgc1zWImx+xYRAqWomuZiRVulcOS
X-Gm-Gg: AZFdTZe8J/4UgQdvGgoTNgZMzPSOQcsj2SX/THVQv2O9yOU7xe/6nVF7Y/+WHxci0eH
	axDjpXpPJQbGIi44PzNoKgTFBSjxNg2hVl1LMQwx09nf9OlW9SK5XR1pqZDVuQ4/UIOvOKWRNxJ
	juK5d9cvsWmSLzDf9SxRbSB1NTO1XPhQuu9QpZfYY2hOh8gfF/ZUbfiibR/y8lDYBAr81tRtXrO
	FS0xPxpVaKB5fwF0duaaA3aKjN0QB8amQPTRQHN6jBtSlIdbBejV9O+foYVkeyMTYIZ505Zsy9z
	8ZPsD1qDIMNekvsBL9v/yYE0Ixyl8j8oo+DWQIypfBq4tabDKPMl76igDUIgM6qr1st4YbDdMHd
	MlPSK7lIT7cqIgUv6Dh0ykfO6uYl+DqXO87QsUFKz2WKFs3fTrGfjKp3KJ74Ts4AUfL1pJYCe9c
	Wc9qEwlc7VaU68ZHuafmaOWVloFUgwvARrbsw2UhdqW0x9RKkUdwJI4LaeWWMFGq+qjlFOdjooa
	v40B3OST57n5GGZeYV2EIB8MOYMOZjyn+Dh2kZUoEvKFEE9W9Vsh+LLCmU3Kuh5JarL/rLPuzmj
	9CldGvLYpHhRpdusqaSSTwSC3K/lZMwV
X-Received: by 2002:a05:6000:2409:b0:4f1:5f15:6fe5 with SMTP id ffacd0b85a97d-4f15f157272mr27285809f8f.54.1798726638862;
        Thu, 31 Dec 2026 06:17:18 -0800 (PST)
Received: from metepc ([2a02:6ea0:da08:3030::14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm75457010f8f.23.2026.12.31.06.17.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:17:18 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Mahesh Bandewar <maheshb@google.com>,
	Petar Penkov <peterpenkov96@gmail.com>,
	netdev@vger.kernel.org
Subject: [PATCH net] tun: don't batch zerocopy packets
Date: Thu, 31 Dec 2026 17:15:42 +0300
Message-ID: <20261231141633.368934-2-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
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

A zerocopy skb sent with MSG_MORE can sit in sk_write_queue until the next
packet arrives. vhost_net_flush() waits for all outstanding zerocopy
buffers, so stopping the backend at that point hangs in uninterruptible
sleep.

Flush the queue right away for zerocopy skbs.

Found by Sashiko. Tested in QEMU with
vhost_net.experimental_zcopytx=1, with rx-frames and with IFF_NAPI:
VHOST_NET_SET_BACKEND hung before and returns after the change.

Fixes: 5503fcecd49f ("tun: rx batching")
Fixes: 943170998b20 ("tun: enable NAPI for TUN/TAP driver")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
How to test: zerocopy with rx-frames set, stop the backend after a packet sent with MSG_MORE

 drivers/net/tun.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index 684b9b86f..a72a42258 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -2000,10 +2000,12 @@ static ssize_t tun_get_user(struct tun_struct *tun, struct tun_file *tfile,
 		skb->protocol = eth_type_trans(skb, tun->dev);
 
 	/* copy skb_ubuf_info for callback when skb has no error */
-	if (zerocopy)
+	if (zerocopy) {
 		skb_zcopy_init(skb, msg_control);
-	else if (msg_control)
+		more = false;
+	} else if (msg_control) {
 		net_zcopy_complete(NULL, msg_control, false);
+	}
 
 	skb_reset_network_header(skb);
 	skb_probe_transport_header(skb);
-- 
2.43.0

