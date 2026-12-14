Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797244519;
	b=2TRqqFUR+ae58Xa3xreNamD0RYqlYbuMH156exiCcALgI4ti+XdGk6ZCmiMKPVO/DG/H
	 r5yAVjVUTqSFszdU5Cwp+kRT41Vc5EZcWrBm1wA3XstB404t0tq1t3i57zs4hiY9DnyTz
	 GmkZ7Wp6mIBKvtPbEOQHWxSwr+oOuX4ETPCkugp01hQyi8RTzo29Mx+Vo2A1m9VLllXl2
	 PqaS8By/+phUMINPgTSLGJ7tJzNw64uiMk/yQeRrYbmWBXPoLNJxwGwjgGt3pLGBSPF9r
	 fAFymuKr0RhUTawZrszWpj/QcKo2tQJTkmMIdrNLRpv7p6XzuvpXFPi5vSay3odlgWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=G4yxwFohJMHddGwzoPT08bc/8tQY1MlaHJZtVqLodSU=;
	b=hHPHBUzr8qv7x2TvV64onSJis+ubQRBY589BLPC3VJahiMDSy9HGZesG0y3wy4lGfpcI
	 khlekYIfnws7x+Yv+RdHg5G39oEMgieALPzHofR0mFRf2HnkUmRACrfFR8m8rPJ/l6iUY
	 OUwXlys1UN0BUI2nS7xJbOeiTl9Sgf1WN88CmOLiuifxEvdNt6QsbytlCrBXJ50fgMAyV
	 1c6TvLSFxRcGSNrqS5ahUj/KCzfom0ptVs8FDh7271eVhAaGME2UyincfiM44Oy9fOhEt
	 dhc83Pii4inI0nza/oAyqE5rizb34FBX+71ZqUBGNjYih8mzdvJ/ddQl5xFZ2L4D4Dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SA2wx9zU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C65A8606A32F
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 10:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C65A8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SA2wx9zU
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67bee1f693bso1721436d50.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 02:35:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797244518; cv=none;
        d=google.com; s=arc-20260327;
        b=P9XqEMBSQ6NnnoXkYZm0dQ3q0EweuRJpYzx55lAuPyT+cjSDazwJ8aiEPHz2q8OoE4
         8dOuECKzS/pizOY+zLlmn30ueTNnBGdWprldBhgY0MyjRqwJRsS7XzklFyoHQheAfYWb
         yL2tczNQHV02SWN+ig9vEIDTFrN18iW9SPzPSMdGqVvKn5lVtqcQJokT8eHxJXta7qco
         6XxMm1RgDiETZOfQBSBiY3brnRrJcCD7VgHYBcB58q5LK/5lLf2Eu8qsXtZvZGkgLTnd
         qqbzdQv/u1QXhIADpViT4fOklOWm+Ujf34N8X+onWThfrrZ7ZOF6rV4QWd1mN48qwdLy
         xl2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=G4yxwFohJMHddGwzoPT08bc/8tQY1MlaHJZtVqLodSU=;
        fh=Pg5shCuKuN3fA4NTIrF24JFMkaZ0PqMQyKPhZwFTCBo=;
        b=GFW12tmbMOH8BTgFG64ElYq1r8TeRYLi0LWGRJolF1Pjk5uWWTV31XyhGbQ7AdlyOl
         agIy5qIXgK2/RZv/xLBjthwhuXElkGix53+I0J7vgJIWE4gwkSqX1cTIuuzg5fqloogS
         47A7OHaflwqEXs3GjWht+Lyn7Cwr5RyqIlqudTds/A0nKOP8TgoiHsKoaKN3V0yjhmY9
         ShAJxIxBXlcbpaidWhtsXfUvQMJjKJXd/8DDgBprluTVtPh52fCl+c7b9fquDgbnWilS
         XwwgPZ9EMLVt9/OGTlG4q450sYiXAnllTBRUc3aK1UGs7RGTXpKv8ZY2gi715U7FT+Mm
         NE7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244518; x=1797849318; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G4yxwFohJMHddGwzoPT08bc/8tQY1MlaHJZtVqLodSU=;
        b=SA2wx9zU34fjFABmD4rH8p8nH0xShxuktoIK7HKWvEc4EXGr+g6HyMEuyfULclEhcF
         XHv8fLHA0BC8ED68i24JIBRMvxS9LGKo8czu5z1lJbbA8qUk39DNd3mGeH4b6rarC8CE
         OE9RPMzh9s9kNNNxWHzqrY7F1BkbGCmXhALGTWYTuxEcp9/uYFRF3zIkCgc5v7m0gsxY
         K86n28ofm4QiPFYkOmPjbWKm8l1hzWGuYoUecTlxCLble4ft+7ATAFvb3owT0iYCvHyM
         t0qQfZpnAinigRUQS05JD9gPpuLALJu2/8G1NdtSXx4EytmDPmzxEmU/2x+NrpfSqqKZ
         sAZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244518; x=1797849318;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=G4yxwFohJMHddGwzoPT08bc/8tQY1MlaHJZtVqLodSU=;
        b=gUFzJl2C0MnuEYOH7vzcLAl9Ci6rR2llywNmhwaO/vUOB535RiAh7JZ48BuW1gHUy1
         RPDU/UQYCtuuLAPC5l+PVhPEeguEh6kuLjOJ6RTQzGi92aERgooaiDV8RBWmigAZD2ic
         pqgAkxHqTHIS4WvbpctQGhRKKZH6D90wS80Mevo8HdJaP60e5WRwRTmOhy8rY1SRRx/9
         sglHT9U79cT7hu5XmM/BmBawk0/6Wrtkdzkq5ngxKy8fED/8xBjDawrvsuiPt5I4pWA1
         azNwmFMzdD3JbXLcqJcSGxivO38CHimH07cTO5thWxmhPaqSLC8OBV8Z7+2GIuQbDPl+
         LB9g==
X-Forwarded-Encrypted: i=1; AL+hErG/LhgKM7NlbFxFtFJg+/aICYif1onsQy9RmzU9lT4ANVGo4N1JasL0zu7w5BowQBsyqYoMt5A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvoZaRw0PD8anZgSZXhLcmbfhZl4i7CSscmRxWCSnH2GFctQ7O
	lCeMpwbKtjKB3YSIufn4v9+1tdLJsDj2M1Z7IibRSL6cHhRut8oe/1cPm0PLsWwUbeZlIeSWV5/
	4xO7sDxvcsOQTI66DJQqhqqD8iWcDHo8=
X-Gm-Gg: AZFdTZfW4GKxg9GKSd715IEEwR5X60o0wxiN97ezSHhBj1nTxgl1WoCvHlxEdbJRkJG
	TUSuaaacHqrGrmIIOygnlHhixv8HRAbXM0d0Gmzr/KW5AjzPccZhL1LebdTZYCSIQblkObOKm3j
	lh7rid5I/sgW+SM2XSCt42sL287doQXCLkyMFPMezzVOeEzP3NZ7glj4RKrQKrz0bMUi6ow1tYn
	cGtcY3LSBt6dxHZgMPiRv63lPTnr6yNxZDDZTPZ5AYNPGba+CoqmklPW2W7D0gWlzHePTGkmoAy
	H1hw6gKl3KRD+Sh8aRZK17GCfa/sw4EeuA8jxelYiw1qZqnKwftVtS9iQ3OtIG6Oyx//QsFY5Tr
	aG09xYR4v5Rc/nq9ntzmwgheI7rBGej1Df0MzB/j2Idnfg2mEYhLo2yjmJJWRognC0byUzhaGLz
	Oq8lE+2SmfhdG0suAOTpppdbLUXAbJHlxrN9Av3C0fqB1ffUXLDWlfB29xgHH+PVvWz3pqvYpiy
	F/FtvjL3wK7e+L7z+f2Z1yw6SyaZf9/QPa3g2We
X-Received: by 2002:a05:690e:b86:b0:680:46e4:252 with SMTP id
 956f58d0204a3-6806448730amr3245569d50.31.1797244517686; Mon, 14 Dec 2026
 02:35:17 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 14 Dec 2026 05:35:17 -0500
In-Reply-To: <179724010937.3294.15993087010437518104@kernel.org>
References: <20261214091700.500-1-luob87709@gmail.com> <179724010937.3294.15993087010437518104@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Mon, 14 Dec 2026 05:35:17 -0500
X-Gm-Features: Aa3M54rxwG-G0i6BOg2K17uRAf14dRocS9yqYZ7Ph-k8trPbNkBzDxLhQMwt0HE
Message-ID: <CALa7h7F0z9KJ5rCV3LN2Jzkwr-e9-YcQHDJ44L642c-FXN4paQ@mail.gmail.com>
Subject: Re: [PATCH net] mac802154: disable beacon and scan work synchronously
 during teardown
To: netdev-bot+sinfo@kernel.org, Bin Luo <luob87709@gmail.com>, 
	Alexander Aring <alex.aring@gmail.com>, Stefan Schmidt <stefan@datenfreihafen.org>, 
	Miquel Raynal <miquel.raynal@bootlin.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, linux-wpan@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

This issue was discovered by a static analysis scan for delayed-work /
reference-transfer lifecycle inconsistencies across net/mac802154,
followed by manual code inspection comparing commit f89a03c1e1db
("mac802154: Cancel scan work synchronously during hardware teardown")
against local->beacon_work.

It was then reproduced and verified on an unmodified kernel in QEMU KVM
(KASAN + PROVE_LOCKING + DEBUG_OBJECTS_TIMERS) using mac802154_hwsim
and nl802154 by deleting a radio with active periodic beacons
(reproducing ODEBUG: free active on mac802154_beacon_worker in 5/10
rounds before the fix, and 0/30 rounds plus start/stop/restart
functional tests passing after the fix).

Thanks,
Bin Luo
