Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441618;
	b=WbMf6euvOvLVP8bx+VkQDilbxodwcss0IqMDXl2YXw3nqw1ti5QfcGYsIt6PeufkIIs8
	 tsnBzNO7UP5qlFt7VY5wd8tUSuqoZaMX+xrjLOSASJOAR+v7lk9TZoscV7HJus5MifRtl
	 vgiNCkgv+SBJdiRdDrLoUtUH972LioDoHle8ljBPUunOpqTel/TYLZqcylKHmAbnJWQex
	 ODyWHhaxdh210iNi0tzQVRR8RK1gk8pSptTpbDxDL8IKlJ0efWO/Np9xu2f1qncyTjT9H
	 XCXkgcysr229vl1ER3Ps67oNwE+2cPS6w93+JahY9tFWsO9t54tT93evLejsm6BW4LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3OPG7gNWMdiW1Kt1QTEIYr24XF1jO85sAEyl6zO9trM=;
	b=DXiX0ByhCKnF/NFkxrJlDk1kJ3tVyQl32DeiD9Kj8aQhVoUTIv6YSpEsJavb/d5Ganum
	 Ryl8s/dwCseXfi4pbygBtc0Ps+eRaXwbU0Ln+3X8zX7s00jNQwQRc6nELaw+eJixbmRPY
	 OsHPKg0TdOM1fQUpGDT4jv/DSaR+oDz1i04mHF7CmQTWZ4PzrcsQsFFeqbTeip3TVVDLy
	 W+PnWeLhNwyqNqeuaPdGe51/R92aCN3zQXuIgqXa2J6e0vRmYF264U61DbaTmo2LKm44f
	 Ls2pNE26BrHEz6hveyBFFrq+Cq03Xc1wGwKtu2UlfH2hb7xRyFgRgUk5F8cpem0rEJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=habKCDdz;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53507606A682
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 07:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53507606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=habKCDdz
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso1638657a12.3
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 23:06:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441618; x=1799046418; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3OPG7gNWMdiW1Kt1QTEIYr24XF1jO85sAEyl6zO9trM=;
        b=habKCDdz5C+sooHUNbz2Sj/iF5hV00QgihVQUbQgl/WV80+80tlcB7zq2QGK+Fc7uE
         XQHs6p6dlLtC+9LrOxlxJ3rmxcgZsMKnN/qKNgRn1O4gQ2O+Fc2XxheeBMgG2cQZZHSV
         P62G1/htRBkWcf+Gn2QNXqEZz16XxCR/2mVDTDT9njr0RGRh41HU+Ybs+pY7vj1fesfe
         OOw3Pn8FOnaZVaGzIGmVX02zdMT1wTtgJjSLVC06GygZr21tlbbNrhQ5PlWx13mkG9Ct
         Z3t/PJpb4GOFaYqvz2CEz419Ma4MybGvyeLdCZ9wmTvPgVYVLHdGkm9uZrVCyz+LFyna
         KLoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441618; x=1799046418;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3OPG7gNWMdiW1Kt1QTEIYr24XF1jO85sAEyl6zO9trM=;
        b=d74VeeybWzEtLylskKJHqaWuHY6HnuXrWa6fCROlP+oHBRbvxAl77GugVSlmBBnOEP
         mNivCEs1tO4ufNrzpB7oHVEHO1Q1S4lcV1HCe706mC+lw0oWozOwhhUdYucFel7r5Cxq
         q79GBQjmAtHHTtp5LmBh5SpFh2NAkdyjpHRkrNgZ9NE8rrnndvZoID/9bO0ptQW+N9Vz
         PEvHWOuHrclBjtSgDMMA/6C5JV9YDhSjHPWAQsWiaAeP1QZdoj7v3mAtAbNSru/bI248
         ILwJg6MTI5eYRS2XwmoOcOe0154Q2H0WJz+xRiELUkQ/10G0C8SzjgiQAuWnUaOJr9Pa
         vngw==
X-Gm-Message-State: AB4q+uFgLIlmlr/6s1XBP+ZoEzVCx/rYyA06JH5w9tgWYyxZzAEyd5bU
	dEAvObJH0xYYEKkKBeB1hJYqwpKFGVNVenq1xXl5VstYj8vJ5We510KtSO0ZEKcOF+g=
X-Gm-Gg: AZFdTZfGYS62NZMOI9zgpxc/nFfKDkJWCWoifgxXvmJ3lnwRfX4yMqnaXaQWDiqHsHJ
	8d4L/dHW9p15hxs6AuFqXzrvpl1yNAZ9AmUIRMA2WKX+aJfnFJo+FTiDccZw0/w1BrMVo0eB22h
	VHnUqJwoclAqamdU4xpjggbIiixlk4BUnlozYE4fupOFU1pDf/WOEUkTzBL93TOvzkX1UdkzKvg
	LoOwmF+FcuBxwbUD6sy7+J/U9NXCaOF89qPzs0dPXiNyd7pyRNLv5VITxkzNk8BTrMyWka+cBMR
	ejV69WIJy/z9k6wFQ/StRgGHaS+mEmT+7ybD3Poa71+7Hn4qrFRAUKQvh4i0EheB1aRb8mdXb4a
	yuEgLJIWNAzyjtZdoCmr19f1jHrrwCiCApg+7Q+cGhc/Qwo1RiqKv+lwoASYOvE5fIcCuOS9ueo
	QpiK5h58I37Z7Gv8EnBrwcW3xK3XlGo/3KWt4JYmGT84yDnqheGPWf74hmeoRKQP/Z7Q8xCmp2b
	jYdmJZzrkL3TSrRJFIMkrXTo+aUTMgeEbIio25INpSQy/v/u4MhzLfXzyHo/4bqqTVoCslHXgsL
	pV66uUlxxGwK9Ahof1ODUW6wU+1BoJrZTtC5
X-Received: by 2002:a05:6a20:748d:b0:3e0:d038:eb22 with SMTP id adf61e73a8af0-430dd31f0cdmr19012581637.17.1798441617546;
        Sun, 27 Dec 2026 23:06:57 -0800 (PST)
Received: from dell ([58.246.183.50])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm19310342a12.23.2026.12.27.23.06.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:06:57 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Krzysztof Halasa <khc@pm.waw.pl>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v2 2/3] wan: wanxl: fix off-by-one port check in wanxl_rx_intr()
Date: Mon, 28 Dec 2026 15:06:34 +0800
Message-ID: <20261228070635.1922244-3-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228070635.1922244-1-0xbeac@gmail.com>
References: <20261228070635.1922244-1-0xbeac@gmail.com>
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

wanxl_rx_intr() validates the port index from an RX descriptor with
"(desc->stat & PACKET_PORT_MASK) > card->n_ports", even though valid
port indices are 0 through card->n_ports - 1.

When the port index equals card->n_ports, the check passes and indexes
card->ports[card->n_ports]. On 1-port and 2-port cards this reads past
the end of card->ports[]. During probe error unwind after a failed
register_hdlc_device(), it can also dereference the just-freed
port->dev pointer before wanxl_pci_remove_one() frees the IRQ.

Reject port indices >= card->n_ports in wanxl_rx_intr().

Found by the Sashiko AI review of v1 and confirmed by manual code
inspection. Compile-tested with W=1 on x86_64 (0 warnings); the
out-of-bounds RX port index path was verified by code inspection only.
Not tested on physical wanXL hardware.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/net/wan/wanxl.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wan/wanxl.c b/drivers/net/wan/wanxl.c
index a1c6d2b..57816c3 100644
--- a/drivers/net/wan/wanxl.c
+++ b/drivers/net/wan/wanxl.c
@@ -193,7 +193,7 @@ static inline void wanxl_rx_intr(struct card *card)
 
 	while (desc = &card->status->rx_descs[card->rx_in],
 	       desc->stat != PACKET_EMPTY) {
-		if ((desc->stat & PACKET_PORT_MASK) > card->n_ports) {
+		if ((desc->stat & PACKET_PORT_MASK) >= card->n_ports) {
 			pr_crit("%s: received packet for nonexistent port\n",
 				pci_name(card->pdev));
 		} else {
-- 
2.53.0

