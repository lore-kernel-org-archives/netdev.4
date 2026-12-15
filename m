Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361481;
	b=d/gp2RuHPyG//7Qw5zw9lRxbvTjZBAhcUoJV3R56qTBs6mWSzdVDySidjx/AmurCkBn7
	 /zsFVD9tHwYqx9dUWan4sJuAFMmBtK+9ZrqUg8KjjkA8Q2/zEbvmXGueVikYntcYNiIwZ
	 GfGTSTpUPiwTFLI8oRuTdxo1j1h22HvpJ5jT8CkWhlFGQZPZwkAlv65RUX5JrUde7XqZw
	 ccTcgxzXuJJSQCS0IycNBbBoTbty/EG0WTyvAXHq7UGmh8UclkbE9xSE+N0tIIsTtFZ6j
	 sG24v0BY+k3zFcVeZDIEuQG7Z4Whl0rkOiZwGyU9PgOHDM8K5RXf7UkPMnWqeA9SawA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=DzmyO11wjwLisrNsrJYLJ73iuWs59SIccVfd6HWwkHc=;
	b=AGM5ZR8W8SK8gUJFpy3EJf6EDo794nFMOFtccvTNIInGV1RHf8EL9nQDZQYNv/0zr6NE
	 ypXnTHVfIBpFXn3sWnIzjEcPUkQuCRCmwsslWN+GTK2IiJ+M8Tw/FOvi4kLwU5/aNttef
	 YPqwEiY9fQRcXHtXjGJU1lyyGrHtfHp6NDtNa1rVKaPbdMcPQDToW48Q1NMY1wZsT0sYK
	 A8AQe1jLhbyFCBsXDuOxQMTmO8ccK/TKmsz0b4Zy8niJoV52LAi/epMK1pwsxzbLmI86B
	 cWB4VdzofMM+p/0+GZiIlCJ1iA9wrHXkmc3a369bQ1mQLz7nUZJyb8sqX2RmXmDiFxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CbN3rrej;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E1E606A327
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:04:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29E1E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CbN3rrej
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-847ac7ccd85so1059572a34.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:04:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361480; x=1797966280; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DzmyO11wjwLisrNsrJYLJ73iuWs59SIccVfd6HWwkHc=;
        b=CbN3rrejW/zUlQOzGLUoH1zuwMJUiCKCJQgoX59XRx16lvgsU8NfkwLqBUXNTjcyWu
         JOLH0G1pW4RmUzuQCJmgz/4k6vHGbs6BLgRmvKEap/8R2ngt4q1nY7/xiDCnT/k6gkVl
         Fkg74ydYhGnidPb8b8shSye9F947ZkcNVeQqyGUgL5DYWf9G0ob3hv/lf7gTwT24jkZj
         Czt1ArfUoss5p4+ylwQvHOqbIeAOhLJ3apL1kJhbBKH7z/E1jbbonTRBR5LJ5ZdeWD7w
         fucQkvFIlq79mSRe4O/qVqb2RIGNI8lCtNj1twbt/1fG5zr0qAz8uPRvq4+b92Ux15w3
         G2Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361480; x=1797966280;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DzmyO11wjwLisrNsrJYLJ73iuWs59SIccVfd6HWwkHc=;
        b=bmDyMgXBJw/w1DZafTtCnqQ4fZEU/V3ZDhCivtE0EktK9rq7QIys+6nTJ7QVhxgvaA
         XHvDikFk0Dvba63rY7MFNcktFucB8kHjYXFy/StoaX4MmbR1nB1/ZaEaZfXC4ujqVRCw
         awtT4yWSGA3KNlN0/V/1vOzCI43DIl8qOQfpO+EVzb/Ju9Z4yMMmqkpgqEon0OAseWnV
         w3YzPTDjLDq+oCkGMhSUfg3trd0ZXx+eqa+2tGudaks0KPtOJ1Lz4sXGa2WHz7mENaG/
         ClXPsnx2ezq+skHAjm3Cz3Cx0j4VDl9AZIQlN0dJ5oAqWBxm7D8QEaD/FgjI6fmpQA33
         R+qA==
X-Gm-Message-State: AB4q+uGY32YUXRcapdw3U0xq4A4R8K+CxXaMjgl3SPn1+FG29QcNK9wg
	dOO0Z9GUmRZFiIN1rw1zMwVYCKSV1zbldNMGK0dV8cWsYvyhoxazwkFW
X-Gm-Gg: AZFdTZeKqlO5MDg05wIGX1WYi0SZ0JGOwykd7w6eLSZU3H/DOgAOK1muhXkrbJ9Njka
	tI6TbBtUOILoGt5bORsUwaLNrp3GTIOfI50Kn0ow2LV1t3sQ2zqhdFCuFNsBpqrkHTDvvwt6qph
	RtzXtnDilk3WunCG6PdB6vPPMoiCxwWZEz+8FZBtScADOUXj7CW+NJIcsGGREe/jCpg/UETnb7q
	ly7DJHIrX77xBSn24ZfUCBAqiPoYZ7j4FnEj2ypTnXk3v1zgBk5tUNeE8aSN2UpQ/MPJtLIl87F
	xJkMlbWOIy+qVmz9oCmVon5ZQcaUcqc3mrU8D0ZgwMjgN1hCtjWnRDyHTlNUA5j94Q2RFx00OqW
	EZD00w7n8WAKdzyyYvoNEAdwLxbPwxwOq6vwamr7D5fh4cidT4o/Oz7iD4Ph/VrDrr2c9SVjOq4
	jfia5mm9LLlKJVboz3T1lUMf6gUGRftqebEcCu0A/M/6YqvvAWkbsJP0Yl4JB/kOggdNrNUxQSY
	E+T+3l2xPANiTPNgncn0x/MZu9rSRaycN0UXJQOY9tjFg3VqC2xXW392msD4ZvrfjqZrYgzkHZc
	Xfj/bVz0cqSoJej4OV+qVlPeTWXz1Qjz1CcJlnuTsg/fuLK7CR18CgncsBCRLlCnz3Jh4neuCkQ
	JYsWOJH5tZyDJp89OFd4MsJAtIL6Jg+PH7quWtKtKIUDy8cOhLIrgCLsltn1QYqcyclAv7ZT6Nf
	vsUjkdRNPR9+XOITHSar3qJ5UqMoaJxPvvbxdBX4G6Wy9ymiMYqoomyY3NnoQZsc3aYdCItSkWr
	otm
X-Received: by 2002:a05:6830:2546:b0:862:e9e6:6297 with SMTP id 46e09a7af769-866197092a7mr234004a34.18.1797361480093;
        Tue, 15 Dec 2026 11:04:40 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596200ed8sm2800746a34.24.2026.12.15.11.04.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:04:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 12:04:31 -0700
Subject: [PATCH net-next v6 3/7] net: stmmac: dwmac-sun8i: align EMAC_RX_MD
 with tabs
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
Message-Id: <20261215-submit-sun8i-rxall-v1-v6-3-784f50f01fcb@gmail.com>
References: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
In-Reply-To: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
To: netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 LABBE Corentin <clabbe.montjoie@gmail.com>, 
 Willem de Bruijn <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>, 
 Ong Boon Leong <boon.leong.ong@intel.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Sam Edwards <cfsworks@gmail.com>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Use tabs to align the receive mode bit with the receive error and
threshold definitions in the same register.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index 90acbec394d4..c5b65b76abd0 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -196,7 +196,7 @@ static const struct emac_variant emac_variant_h616_emac1 = {
 #define EMAC_FRM_FLT_MULTICAST          BIT(16)
 
 /* Used in RX_CTL1*/
-#define EMAC_RX_MD              BIT(1)
+#define EMAC_RX_MD		BIT(1)
 #define EMAC_RX_ERR_FRM		BIT(3)
 #define EMAC_RX_TH_MASK		GENMASK(5, 4)
 #define EMAC_RX_TH_32		0

-- 
2.53.0

