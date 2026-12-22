Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977303;
	b=smJFSAhAPdS0Ag5BIumwm1YosEnZ5vdStA2IjyGR4+cPOd0NGQ/VxOgGCH+gLRFa0Vrm
	 mBEuSpYuxZ/Cnw2pXU7dDwLHT4DU3zAnLMipZczLfz9tInty5lcv4k2ngEO2JKr/vW1un
	 PyVis8RZE9ymdoHwiC9Mc84Sma3BgSYmCXRDsbr89vnpPJrXcy/0Y4s7u5MR93YmVgRTN
	 WAmGdDfrcpyECW1MwzuVCLDp1AVhTev+c0ihIF/56qLqjcBEjTBJ6fegjJVr5LnYQ5Hew
	 UkIJ3Sk8rPqEYrGjPLjhAC1UGEVr/oajNiHAHm/RHlD4Ga+rJ+Jh4hGy0gV7tBRmzQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Mq379IocqA3pZDWjO/Tu8zrPT2DSkv0NoeAik+I1Tbs=;
	b=1nkCVhoRVAAcahLVnCpIimu2nd1GFw4m/90gmE2FsD8V+VPYrOE3JzSxV3dgA7s1FDPB
	 VZEEkuu5xFEefTgcCxE71Jm+aWXM7RtKpEFF6OpB2DT9/GQt7kD0FHdZOxLk4P5Sgozbj
	 tsTscMjevacUNtES/C6SlxAh6F42fq2wFuCp2usRzDBoT87sYhu8mj4N1ypN/T6vpVlxS
	 dnA9O36nxqoiye/h8sFI27NJj1891RjMMEnEDDNWZdexUmeLxr9tpJQ7tSvCeTTRQdBzH
	 l9c3rWhQWfgXjN09ShufElTrbngGONyIlBaZa2jfhLvWD3vn0hY4Hb+T8HZ+b96oaAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LHT2rkGO;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B00A4606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 22:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B00A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LHT2rkGO
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4d26094beso11436697b3.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 14:08:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797977302; x=1798582102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mq379IocqA3pZDWjO/Tu8zrPT2DSkv0NoeAik+I1Tbs=;
        b=LHT2rkGOykim5BlJPKtj4igO14JffF6bdlqd/njhJDoHT2iWYtAcnvwb6JAnTTO5Wd
         gtU66dB8t+nhepg/ltugOlq60F3F+AbC34e7zjNPWY5dY/wmsnuzLm0IbiKCj5vcDLCS
         KhP9MuabkNMrJb++OZDC8J+B9XDHWI+/5wFEpDhXktZvUwlG9jj5+EMC9C7t68lNYBNd
         exwWl0wXsFKoQEjy8nf0G11WPcD7RGho6HZvV0sc5B9t02oC2OvbPR0aL2k9/cd0BY3O
         KQKixAC8HIlrvox4oeo1YWFCSkK7FQ/GzN4FPW8bFA9OuK6esVDIIQ6ATI9d7qbJR35y
         /tTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977302; x=1798582102;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mq379IocqA3pZDWjO/Tu8zrPT2DSkv0NoeAik+I1Tbs=;
        b=uJcIogQK0heSaTkx6QbustO52CEMDyOlxf2J8YSs8YouW/RPOUpmCv6nOJTsKze5dm
         OQaOLe1nUI6G0VgYhHveIVgmdxKpldC8MphWBEkhYgHcQN1hR4wKr8UzZzsjwHTPjT42
         v1RzZ5TjbtZa/2TC0rbxPiw8KdC1VDOSS7syX3a9miWqpVSAmT42qkIPSjdt2caxVvyE
         VJe1jJEl06cP67TfIm6xqH40NcpbjwTsD/RKQIDVVUBJ/7GY2mxfLblp5GcIfDlRNVpS
         5Ksh5x2WkByU2BrbfN3fbHa+XcKTYimdZWRpDZLDYa9RcPbgruEj0PkRdKqemBUz3SK7
         idKQ==
X-Forwarded-Encrypted: i=1; AL+hErGlPmNCbycERA5tXmiGW7pRSZaybbinVvXYDmYPaFP7cFxkSqGN9GEEgLNbDyXwdEMJWEjt3T4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ/Wwd9Qf2CF3CryZddHKpzftEDNn6xoYWOyXIXEQjxr1w0t2Q
	yZKp2NDci92sNlyr8+deatti4kyxKzTQujIpZWydnSLEKBybPXs5l3TY
X-Gm-Gg: AZFdTZctcFul7E50d0XBPDYR8sgcOUtSLI2ISLRcRa1jbhlMHKY3t3Y4bH/cjTAeFFL
	Woep0oaU1lt9Jc0P1l8QXNV477Shut7y0KwrqrzkRWEmalOsi+xj8802r7+XRvz9lwZ/B+FMJS/
	onRGKliDjkeOk2qP3b5alWj+4pS6kjZudxDk+y4c63lnwjIpMAoMrOkiraP2q1bz/ZYLK8olwll
	h25j/D/8QGOKr0mJmVrOaQOuATG/IJEMC1e9JxuTgAhSV6Qdc+mUsY2Rfx14hNInw3Q/mNa2H8C
	oQzmu0PuvZ2ZJ8fakBRUCbPuyFsENiOyOF1VbO5OGMeyxxfm7SE1n2cMCKIqCNukWHPBCBruzPQ
	KNZ9nKNPDfKJtCKRq0J+Ti8HUXmtOYF2i/co+T9/fHT6NALxb3aYXwYki935bYytGFFMswSR+EX
	umG+s2eByQsZPr7u7asG70O6cfc8djSJqKdgH9rDQkD9DNCJxnUbmUaDji6yyCX/aG3f7EkWk7W
	lWaO9sHfLZIMpXoionwBRejhg2Obqx4sRKTWfnU3qNq8Z+m0imIiGOEXeCQ2ykKM+kCW+cIiZBk
	PuuqpPx8RsfCX3Gm72NLedBfEK44lc9xp0QU8Nit6TS8fSfZFVJYRQCPcWPY3pEyZMl6YB2cUC7
	Xg7Cj/g==
X-Received: by 2002:a05:690c:c4e9:b0:8b8:ee63:5894 with SMTP id 00721157ae682-8b919308621mr12466167b3.64.1797977301552;
        Tue, 22 Dec 2026 14:08:21 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8eca28c3fsm47010007b3.39.2026.12.22.14.08.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:08:21 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
	Jedrzej Jagielski <jedrzej.jagielski@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Jesse Brandeburg <jbrandeb@kernel.org>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org
Subject: [PATCH iwl-net v3 0/2] i40e: DCB state and return value when a DCB change fails
Date: Tue, 22 Dec 2026 22:08:18 +0000
Message-ID: <20261222220820.1792330-1-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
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

i40e_hw_dcb_config() changes driver state before it knows that the
firmware accepted a DCB change, and it loses the error when a later
command fails.

Patch 1 is v3 of "i40e: restore DCB state when port Tx suspend
fails". It now does what Arkadiusz Kubalewski suggested in his review
of v2: the flag changes only after a successful suspend.

Patch 2 is new. It fixes the later failures in the same function that
he pointed out in that review: "Modify Port ETS" and "DCB Updated".

Tested on an X710-T4L (NVM 9.53, firmware 9.153) passed through to a
KVM guest, link at 1 Gbps, firmware LLDP disabled:

  - changes between one and two traffic classes work with the series;
  - when the firmware rejects "Modify Port ETS" (EINVAL), the unpatched
    driver reports the rejected configuration as the current one. With
    the series it reports the old one. One boot per kernel, 4 of 4
    requests in each.

In these runs "Suspend Port Tx" and "DCB Updated" did not fail. Those
failures are tested with KUnit and a stubbed admin queue only.

Each patch names the AI tools that helped. I reviewed both patches and
take responsibility for them.

v2: https://lore.kernel.org/all/CANY+HFeOn9f3ihaC2PZJX8ycvBWOSU17ENH77=fM2DqNvp+0pA@mail.gmail.com/
v1: https://lore.kernel.org/all/20261221030835.2626358-2-jameswidner2@gmail.com/

James Widner (2):
  i40e: leave DCB state unchanged when port Tx suspend fails
  i40e: return the error when a DCB change fails after port Tx suspend

 drivers/net/ethernet/intel/i40e/i40e_main.c | 39 +++++++++++++++++----
 1 file changed, 32 insertions(+), 7 deletions(-)


base-commit: 9287b6bb221d039c444faf4176187fcbf09e8bf8
-- 
2.43.0

