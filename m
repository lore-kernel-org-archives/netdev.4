Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813114;
	b=jSsylTHoYe+SwhuzcX+1Mt0pyEwWHNrFl/4A0TDWAM6BgIyJiY2Cb1eFm+KeMYtwjY4l
	 9Ayb5SpDAS75nI07oi8fBCECnSQwmacR944zgZMv2xDOa2usJ9KLUf0bXRvBQSwdPje4c
	 LGg6LMnHSpqH6CIe2XuYcAYSwkYE90FalC+vYfAtfiZQJNlpJQA6Fz/IVgLNoLf+XYaIK
	 5Yl0Ln62c7ZnQ3Xt+HHTAfgqFaD+FTEcTWs0ODEz+lUsISg+kh+odBCSQUvXgJj8vOlre
	 2yXlNlhLRFVJJJsYSR5hAo1x/OnGhn4dTt4eqlB5gEVRFbAsoFTW/QYJL7sjQsqjOlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MM70kw0+DtVVZJSdugVXX3y+D1ViuulQvkN33eW2xUA=;
	b=yRRSTnz1lrsoHPkubRqKiMoVzT0RB9QhjFOSfpJE8ufjVSSsPJI30sjZ1XDL35+Efgsl
	 SmckTuo107nmMz4rUt9l4oit6ChJCVDU+2okpWxMJxl2Nfbm0i8f+rm4Z6muQimi5oxPt
	 K5hPQbzZ8AXSFCkwOoHSs8582tAzhSlYH48QpezXInMCAUm19VrNo112JVbJz0ipcOAw4
	 Rv+tfMQOod81vrf1ZVh45jyjwn62+KwT8Qy35+8PHdsv3jM85Y6Mt36urg0h62mTFpBhs
	 zMMyYNqfD7MnQcUi55plOFwF8eogDMUEtRUcAIZH0mA98R0Zfo2qsbrffABW/zxdG0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIqtVv5j;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9183A606A684
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 14:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9183A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIqtVv5j
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f77259413aso45467315ad.0
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 06:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798813114; x=1799417914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MM70kw0+DtVVZJSdugVXX3y+D1ViuulQvkN33eW2xUA=;
        b=QIqtVv5jkOgqoTsF6cxRazPVGMVoSHzQzcSYHTDyuUiyNZRgi4XBk459wQfaoiLzmy
         wwtjW0gmECuhl8x1u3juQhEWsOksVqPN/rqX8+zUz+KYaEDkyeaxwfB+oXza0fPqMOQG
         5X1P6sDjR3QXtls981avnSul7+H6xwpeoEJl19VZq8kc62MB/EF/CRui0F7Mpl5Qtadn
         oA2fN1eM/RZjR2KEHck+uQaLgeQFScTf9ovzGrJRS2cuTfoUCX5L8qtCc4VWMjLgN4YA
         ccSTCbceUgWtWybAko3Iy7xry5dE7gHyoUHxMtvEMw4fh20NEU924GaLWnIVREhDRsEY
         WoHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798813114; x=1799417914;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MM70kw0+DtVVZJSdugVXX3y+D1ViuulQvkN33eW2xUA=;
        b=RT+Gwsz3vOGfC7hVpyw9qmZUdes8g01XvMvsstqirlF8xR46qUm8aHT+UCi5xw5dc2
         L7NIlf9FFUk1cv7SlaqTnDbJ/gZhdDfOe9ZUNgkf2oiDqNpNwBra3kQqtMIRNvpVSKJD
         xd7hwVpnf7eSChK9jHxMbpCHHbUobsc41Hd6xI/LepFYiCVOv+JXJeIQkAfHj02jJdim
         AWiKOXC829uAJ39A4tcdzUz04wnzwK9ybicKHTL2Mhb8xRXV7plJ2ySiH3ICCu3vGgoX
         KINsjeCMfkIPViui+5ZjZxvd2PMX7yXW7KN/y69Rdw0xtwqOHfI5OfHLc4P3VSGYciFl
         2VlQ==
X-Forwarded-Encrypted: i=1; AL+hErHlNBUZ9cCaTktIp9+7lu6nA9NrkoNPU50HbPKKuv7EBovjQf3aO9R++i/WJ5eDd0uxXP+l+KY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBA8WkhSxAxZGMYJX+nkpSU3vOjYKNu3HXSf8UKQXFXBK9IB5h
	wIvgOuMzSRK20vKIF6lE/GkMt6oaBKfJqvj80qVqt4PbBG16VAEQvwVb
X-Gm-Gg: AZFdTZecMqr/GKzyVSLKIke6Xf93gpbrnapAkRbe3kS3ZIqV85nbuKPBs4jrAizR/yc
	5cREKtmFDpmIYdW12WUTvaMoxDGyGjXDRYauW3sAhEOLRpmylAI0ZRgFBfACzVZvrM6RQalLi99
	BEaLftOYfVd0QsX/ZrGk8+UQ5GEURtD1mOLKt87A3vQz6PqIyRtG+YfX6v5ec/1zcrr9aKLokuh
	JrxtesO02miSonAhcIWeQlBiKxJhDyki6iz1b0WX3G73QQU1hZOIqUsi0tMiLphzvHbrEfa0kV4
	74tCGuGg0h/iG9u6egVYwUtZAgm1KNo3Aqx9rXZ3+Qjho4hP05Wt4MgGpoQI5pTymfJyq7YIY7g
	hB7gmkRZe9bCPzdmbf7wp92nNccvS7Psuk6G4cMX3fyouMlBf4yVPvqnGs/ArljEuXdlHqyuKQK
	TYbtTW1b8pUERz2A1OxGFRY1pOYlHT6P7Gq56qK31sWDlH4X53TBZ5yl+OsVCxmJutiO1gh7/+O
	8VafN2KSmx7GHg5oQrSi3fFSbgRnN5lCWhE+MyRIbIDVZP60/WUHsTEI8Ndeuj1jHK3opFXk0zw
	mlAsjeHbEVhxCIDLwr/YJaCDG46/Gg3bRQaULpB1aU+ypA==
X-Received: by 2002:a17:902:f78f:b0:2f5:5142:bb5a with SMTP id d9443c01a7336-2f772385abdmr251677695ad.52.1798813113888;
        Fri, 01 Jan 2027 06:18:33 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm270260345ad.67.2027.01.01.06.18.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:18:33 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/2] nfc: llcp: fix SDRES TLV list leaks on allocation failure
Date: Fri,  1 Jan 2027 21:18:24 +0700
Message-Id: <20270101141826.1960754-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

Fix two memory leaks in NFC LLCP Service Name Lookup (SDRES) where an
allocation failure returns early without freeing the caller-owned
sdres_list / tlv_list.

Found by code inspection and compile-tested with W=1.

Changes in v2:
  - Patch 1/2: set rc = -ENOMEM and jump to a free_list label at the
    shared error exit instead of returning directly (David Heidelberg).
  - Patch 2/2: no code changes.
  - Add cover letter and discovery/testing note.

Cong Nguyen (2):
  nfc: llcp: free the SDRES TLV list if the netlink message allocation
    fails
  nfc: llcp: free the SDRES TLV list if the SNL skb allocation fails

 net/nfc/llcp_commands.c | 4 +++-
 net/nfc/netlink.c       | 8 +++++---
 2 files changed, 8 insertions(+), 4 deletions(-)

-- 
2.25.1

