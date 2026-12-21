Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883826;
	b=wtIAdVZE/PaccAkxkOVC8v1vbW3/r9dVz84mUaSCS393BT0lSZ+Rr9MvZGl0b/a1yeP0
	 i7JeRbpqViajv0gqyC0f3xokoLAuBHcSFWbWCeHTMGKMK8lE/2VJu5JVcQbxHxaRNuFuZ
	 J0//TZ40K+v7uhVMYfTxpLrQzaq5fPaQrmOfVXBxydRPzJIQFggWXQTzilE6SeL45oB1L
	 S6Hu14mOBleKVU6LoDDdapyCX+VbgQgxvK62fn4tuFjSKV0QRn9ItSpk05AIxJNAHW43/
	 nvkAgK47G/GB581/ECjT27mOPgJbVyQVcaqqO7vXb+VSh/sFR/sz4frDlz6OOCE9UOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lDvYw6u4/X1h2mv/s9vtDl95HWKSCPuMwfW80VRfEzg=;
	b=bJya/kpCDqPaGh+eR1NBl2ijGrEpgMar73jdRecQ9R9vJXq3WAa7j3+c/E6GPCbMssh7
	 iSjiQ16NAG+6Bz9gHUksnNJAPxSXhUTKBWgGCugLvbDCtrmcfaMlA8Hut474mgzkrMCcf
	 iGArVNcgMWtogGJVMWc+PtW4fkicaCngo62rnR142prka4u9NmfI9e7lsLZaSo1A3yhZK
	 FZdRV0MNKn7yb1IZa0iX71ieJMU+MUafN+cUsRb8o7zUpwH49iSdFaXYyaOCwcMrCVRXQ
	 LULaJwHtLKsRVYL/DRNTJALZdvMc+OJXcqIY153BzWCTgLPWTI17EgHKCg/YkKISdRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LvL8eYMH;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91DF4606A334
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 20:10:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91DF4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LvL8eYMH
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f72cbf9d45so1125945ad.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 12:10:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797883826; x=1798488626; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lDvYw6u4/X1h2mv/s9vtDl95HWKSCPuMwfW80VRfEzg=;
        b=LvL8eYMH6DOhH7Qt84IoeZq1VYIdUK2L6Do6IKAd6NwfQB/i1Bq5KgoCMwctcCdpm5
         TZpK36V9fDSVpNK7K9ptvnO/0ak5G6EgEDTX+d+y4C0YtBJrZER6IbGw6gI/jYH6coro
         DHVjYwwpnxQWuz9DEHrgwIn+H1RyynGyXFolaIssT1TIe3fTYEGmhYisbka/mgw1Lmh/
         tA4iQLfSOoEFiJzCtBR/YjWTLwysCS6qFCCGgIqh0Jfj/2QDMcdwjyFydB0zQszzE9w8
         0uEwm9r2vwH5P1Jhq5adElp0xwwrHqEboCP+UECE7EgfoZE3YWog1hd2KvxaldXg5AkD
         SHtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883826; x=1798488626;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lDvYw6u4/X1h2mv/s9vtDl95HWKSCPuMwfW80VRfEzg=;
        b=qlpBlBovAY90aM/FRipM7kHxETUml44Qi9lFW+SIFmdagOJaKbV9iGeeRRBgHKCybo
         0d3bR1EuZPq4bzNNI9e9R4q4kRKcuLIEWYzPOk4m+fZCqIir2cmV4xid6erhVfIy3Xdi
         hpHErD7MkgUVHm8yjPVwWYD70QjHTkQzrrVseeH/BcxK9VdgJWFt6kym9O1uydo6fN+F
         ZvXltEp64V6gu6ic8jamhrJrCOGzfeIV5zL3RRk/ceWJNClHps/Wy9cLz7WfWQdrJ2Wi
         UtCKf8c/wX7wKMOHIGjBpk1+yO15El5uqLW2pNeJH6bF0p5uTL3s5f0YdxvPlp8WupO4
         EokQ==
X-Gm-Message-State: AB4q+uEXnnu5Oo5o/NITbUNHBahAfUb+x+e3jmusAFoybf8wBGDG2/jN
	8jUQdhmk1lgkTC5kuDxt85bUzqBJ8luhIj5G3M3QIyMNWu/8U7XWsgrBIcNh0BW2bknX6VfxAFs
	LTkEYr6M=
X-Gm-Gg: AZFdTZeg1Zg919HXT6JcnpWXFclfbpbNtNHORKOM/KBmTuaYQxJT02BdzJ/qxAFFsmu
	rAELPSG79cAH5EMBS81chY/TfWPl+hOTR955/DX8pgzvUEueI2j92GkNtYo7LfYq3E1E5rUoSgL
	gyrkS6Yfu2c+cSzJnrJnn8b7q/v0XpRcH8bO6sACe8QDDipeXKkNdChCfbfguY3eg/bt1CmfDIF
	rC/z9zb2A4Wmp4/5VGtul7wgWG44QyNb6ljxi29xrdZBlac1LAh0eJYnj/7RWISPV9BVH7aPk47
	Tl7BhIqNZFIBT7rxm7CnwglefihQw9pipZsV1yk/XdbekelxfIklhg+syLWV7Z/kSbhk0LEEiNV
	9+0mWhwTIUioExm9f+AhUUhwIarmeVoiELGAvu4glapajS8lSAswyOCdr5FIF4JSa+m19yyNtus
	9oYfzSOTSL/A5aJn7DTQV/EpujpQcyNucSM3rElZdYerKGkNOmONrRSrp0+zaBXrpgznhhM9hUd
	PsFfYMHxAgeEdLRExgw2dsR500Y8CLyPl5NLVrvxvWpKS4VmEoS8UUPPhUhmXe82TSWodgwAMWW
	BKnzSFhpZd8ylgAdkwf58dfBxgFdXdEoLepm383k9KU5zbuoltTtfXBj+/enH2k6Qncj/POAxx7
	BbheeOb8QiJ/z2g==
X-Received: by 2002:a17:903:13cf:b0:2f5:63ca:fd98 with SMTP id d9443c01a7336-2f58cfdad9bmr58616825ad.65.1797883825840;
        Mon, 21 Dec 2026 12:10:25 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75509fb9bsm18834235ad.34.2026.12.21.12.10.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:10:24 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2 2/7] man: tipc-socket.8: drop stray .TP before .SS headings
Date: Mon, 21 Dec 2026 12:09:15 -0800
Message-ID: <20261221201021.409664-3-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221201021.409664-1-stephen@networkplumber.org>
References: <20261221201021.409664-1-stephen@networkplumber.org>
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

groff warns "cannot call .SS while an input trap is pending". Both
state subsections are preceded by a .TP with no tag line, leaving the
trap pending and over-indenting the headings.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 man/man8/tipc-socket.8 | 2 --
 1 file changed, 2 deletions(-)

diff --git a/man/man8/tipc-socket.8 b/man/man8/tipc-socket.8
index 5b04d866..b6ec8359 100644
--- a/man/man8/tipc-socket.8
+++ b/man/man8/tipc-socket.8
@@ -26,11 +26,9 @@ will show general help. The position of the option in the string is irrelevant.
 .SH DESCRIPTION
 A TIPC socket is represented by an unsigned integer.
 
-.TP
 .SS Bound state
 A bound socket has a logical TIPC port name associated with it.
 
-.TP
 .SS Connected state
 A connected socket is directly connected to another socket creating a point
 to point connection between TIPC sockets. If the connection to X was made using
-- 
2.53.0

