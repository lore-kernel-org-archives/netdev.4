Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625206;
	b=2WP9U610NmM+sxVHtwumrXGFEBH9B0GMbFJX++qpy8Os3IqcmuD4QTwGK4wG/2CTkST5
	 GqotiR8jYrhiYYVdFHixPQgkx9hjptEF44MNGjcEN7LVFxK4/DN8ZUNKux3Mpt79C0XuL
	 kTimo0Edqf3HF645b8bbg7FcgeJ7PQBbLtAFgR8D7VjJGFq0U4mgfcaXqHQIsNzCrocKw
	 vpkw8I8eFWFrZ9712O7fD+LMn6xfLleCF5sVsgI+wHG35OASmPYYzWhAYxYstoNB/9Kay
	 djzGvOv3qJCFG5NTU0ckZZDgZs7A16JJOTby/aBpxExsubrjMKhpaSozGB51+zdP3/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Nv7ZQNBK3Xm4vivkz7tbIr1WSSAKBmftSmlsTG1CuW0=;
	b=mU9cg11uvn2zsuThh8jFQRLqpyhNkj5b4JXJMzq9vp6PwI1cKG8mdDuydU377TLQj7Js
	 JXWnIXCWjM+VZoD3McI5Equ3Lr7xT2ciZh+RFuYxQU0vUYU6VJfV+8B83JUmxSPTtLeSr
	 KpH/T7BndsDyzyl6nMU1CX0OdFRGkhID9T8IX9FlB8xJ9/LFcZfoVn9riq1uHIg/4eICF
	 BtdQ23owDR8qaT8KS09iSsbMNLgViLnxpNvKF1iUTjHS2reJAJx0e69I2e//fRXn/LVe0
	 r16uFyesrgtktlgYP+Br6jg4rGHrpkWE5pW54rwiLaj1Lyd3PSiLFLR6zxYixNjlWdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAY6fE8c;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24869606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24869606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAY6fE8c
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a9be758734so1419290f8f.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 12:20:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797625205; x=1798230005; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nv7ZQNBK3Xm4vivkz7tbIr1WSSAKBmftSmlsTG1CuW0=;
        b=oAY6fE8cBqZE4LCF73X9WWThy0S0rB78pUiRe/esh7S6UDI6FBidzYqOFJKX2/qmBi
         QjiyCUj0GMCO1CsnShy9MM0ieu6RGUtL36PrRtV0/rw8G3FGecyJi9+KfPVVbbf1cqbx
         QkCxJJBbMMUvjlnS82YJW+dIXC8laUcyrbIWrsqrNFOZqp1Y7fP/s26VRt16d7N6MwQv
         FHzvey3YX1ZOY4DG28Pq5pIRGbGOg20YBF0kW/pbCgHfA+L5OKVJ2HJZ42o8w8u2dezV
         4brygTZLYeTDEDY11ncUHLiJ9yAXo7YWQod095fmhGETUpZ08N1b4WfVW0XoklekqTro
         bTaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625205; x=1798230005;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nv7ZQNBK3Xm4vivkz7tbIr1WSSAKBmftSmlsTG1CuW0=;
        b=wwiOE1Vok6YaNLHbR69N2k9PIpeowWxlBxW42Ina1ifHk8++p4u5JUo5Y06QO7PmrC
         5ORKP8G8PkpzCO/139tNjXLPB15sShyG4bdDiWjSCn+D/7ht1YsVrZT8OpYimdmuYjji
         iqw9rgyZ+IRScFuRKjgsr3nJVOEyqJkgSEHSHOwhUQsTme8mjT0yqlBcZJyRJsK8JF+2
         KNIU102gTc5HJTctHTRMNGcqixbqs2z864rC4B8SAnn+zjAZdpVjJcnmhW6BoVU/KQpt
         DUHs+tafH+r7zCyLgGba8Nne0MZhyV3GDmts05NX3j4yk5Xy+EzmGzznBZJnLK0Fus1M
         O45A==
X-Gm-Message-State: AB4q+uHF7Q3G8oSSuQbqN54YdEbVaTY+YeZRgUKiEFnMKjdOKIyFN+gG
	4vxXqgqnM3Q5VBcuR/rt6BuqU6h9WSEtk5fdyJwkleb0LxrwCCHmavWyNdHUs23I
X-Gm-Gg: AZFdTZdU5/jNrpUyh2AUN+1ydjI7eiHcSGiNZ9VwOjE33UKbPiBTIyVUlsnuUTcqt6J
	in8O/c+XK7UW18bbDIu9aty0+1cVKa0Wed7r66Nybw535w673ivn385wKiXlgp6GQbBKi3hYjYD
	fN8j08GVKirDzEHOdWG7Ku/5KEKmpTWo87wMS7g5Fo+dvMIFFa+ZkANOkuxvBOuf5LYQLWNY7AM
	vaQjpo+pYTtZ/RONUkH6Z2iOAwyNwzAkIr39bFbigZ+7xfHlA3+nlfQxSQr/HqJMPAA6RlNo0Ls
	WJWgJQbu9qN3tC5LG3SeWlFL/0muzB+fZUxc3WFuC/fTkfLzKQQ2n8tRT5xTmnwDxSdcYXhK9Uy
	BMOgyLngpox0WOMjkj4g53x5NdTt0aypQAdTB/2cGaooIrlKFOBW4lamOOujZH4cVPbqttNQ87r
	IZeMAAznXXIfjEZQirOZsavRNX2oLZVaZklHq2a9bnxsfmQ55xL++Nf06uoG/I7wwfNyEKWnTMg
	f6nH3vLqucxoPuipPrsdkcM8kfrX+HLNdLZG1MDoM4cMjWZKZ5I/AqKulPgREx2N1zlXrH9cMky
	YVrZumcf3ZNwlBkE75W9LbK0VcQ7gnxYA43jYuFB7jh0+zZOo0WGZoQPkQZEXuazhvbsPIixV95
	IG1olLECSNkA3d4uB
X-Received: by 2002:a05:6000:310a:b0:4e1:934c:e029 with SMTP id ffacd0b85a97d-4ec1de5bea1mr12203232f8f.30.1797625204491;
        Fri, 18 Dec 2026 12:20:04 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm16844001f8f.25.2026.12.18.12.20.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:20:04 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	Kees Cook <kees@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [RFC net-next v2 5/5] Bluetooth: hci_core: Use skb_pull_linear_obj() for data headers
Date: Fri, 18 Dec 2026 20:19:27 +0000
Message-ID: <20261218201927.1956829-6-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
References: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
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

The ACL, SCO and ISO receive handlers all pass sizeof(*hdr) to
skb_pull_data() and assign the result to hdr. Use the typed helper
to couple the size of the pull to the type of the returned pointer.
Keep the existing handling of short packets in each path.

OpenAI Codex selected these three Bluetooth callers and drafted the
changes and changelog.

Suggested-by: Kees Cook <kees@kernel.org>
Link: https://lore.kernel.org/netdev/1797527797.ba561d51f620b906@kernel.org/
Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 net/bluetooth/hci_core.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 024960e9a..3c5516fdd 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -4086,7 +4086,7 @@ static void hci_acldata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 	__u16 handle, flags;
 	int err;
 
-	hdr = skb_pull_data(skb, sizeof(*hdr));
+	hdr = skb_pull_linear_obj(skb, *hdr);
 	if (!hdr) {
 		bt_dev_err(hdev, "ACL packet too small");
 		kfree_skb(skb);
@@ -4118,7 +4118,7 @@ static void hci_scodata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 	__u16 handle, flags;
 	int err;
 
-	hdr = skb_pull_data(skb, sizeof(*hdr));
+	hdr = skb_pull_linear_obj(skb, *hdr);
 	if (!hdr) {
 		bt_dev_err(hdev, "SCO packet too small");
 		kfree_skb(skb);
@@ -4151,7 +4151,7 @@ static void hci_isodata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 	__u16 handle, flags;
 	int err;
 
-	hdr = skb_pull_data(skb, sizeof(*hdr));
+	hdr = skb_pull_linear_obj(skb, *hdr);
 	if (!hdr) {
 		bt_dev_err(hdev, "ISO packet too small");
 		kfree_skb(skb);
-- 
2.53.0

