Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798898630;
	b=uj9+fumjKeknjq358Y+8aKzCMk7lF5OfsnCM/RykUq4+N700dZ3o5st0MwEthQQB/p23
	 WP6h+0sOvrjpiqzcZgwgHEFtG+6CWKubQcIetgbxTioFgYz/GDTttURkw3NBpaqCp+AqI
	 01UWz0kCaDn90F0ve1sD09ipSETd0Gggtn9tscqCfJQDVzA78VnCvbv8L1vm/O9cGGAIb
	 b65hVpE9DfATm57VXQgNrjWuf+yA7A40RshLI5YhCCNfObzbXiIgaoyMlxnZeB+1kFVRc
	 PzDN4AYAehaqDr40cCyn7nusc5psE44ABvV8KJdo9Tt/2i4DyQ+wBrDFf6k9N82QQ0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=r3YK7+iFsegDXug0PLVw8oqvLD8KY9rcmD6jNjEZMOA=;
	b=vXd6MnC4vn/shKYysJcajHc2uvotNYJpDCCUoq7ElXIayKkYUXoToFHRGns2JmqcJGTh
	 e+IoE53E9+i8SL/THh+8XSDV5pCT6g4jOfTq4gPaV8IPqYXW2cR+RIU7uAhpfGNi4iB2T
	 SBmWtESRVT0aG3yf5caDEwyF6nH0vnBiNvKysiS74BMCgvfzc9Jx1trfzhn8S04e3AhUh
	 bA1dwRuRDX0e3WAsEpD/sq/bYv2MTSPgFqJmZVgg64+a4wpS+WBSRRTpN0yiHDbhSsHrP
	 guqR0UuKSB4Ufp8z0++TgPa942gS/+Gy2S83Jn/w3OcqJgZrvOX/5xaTkmngDFNlxpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="W438B/C+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8F2E606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 14:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8F2E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W438B/C+
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ab58f2d41so21987626eec.0
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 06:03:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798898629; cv=none;
        d=google.com; s=arc-20260327;
        b=j1pVbEmVZft+AC/XhnmD20rD5a8gpH7Js4q4GNKCAzxaY6Tf+SWmUVZSzt/TmhHPzp
         7Zad+ouNPWaK7TPMqZPFih06IGLEU2Yg6B/DOUbMAdyY7MXp5Zrg4dEn5ksSlVn8UP1p
         MSfxvPhQp9Kap4GKVyKwQmiyv5+ttJD9sfkFitDOUiKT3FzfXkt8T/8woCnbAvv9Txks
         eUIGXEHALFiF+kfLV9y7OAetkRyCYv0t6OL/3pzwcs/QIV12E1SrcoC2vIzfm/7KCSKq
         7XYDYlju4R5TrqEjFOq9YyT07l+BORY/Mn0aznCRl0AVAU6PLKNGU5x5PN5CYSQiwys6
         YZcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=r3YK7+iFsegDXug0PLVw8oqvLD8KY9rcmD6jNjEZMOA=;
        fh=YsMDba6sldE4WjwvLAQw/Xsc0XGRrOEtHk448wvlvE0=;
        b=K8CAbbWo5fcMpYNKmbKPkfIs/wXxqUO5kWQskpURkxtptjAZNR4l1Pcr/ziVqikSHa
         Gsvl3ChyArV8gO2s8M3guCX7TEhdB7DCzYtPNKiq43WquBDqFAsvELY9EUf1qA+JynAg
         SKdyXmg+NRBhsACEh+OjTvSZN5Rks9FB0nsIRR1u4si+48Pl5ep5GBSNFC4x7lUiz7f0
         BYZc4LjEauYGsrYLmHaGwL4g71FBZBHeCjtjDT+XXGuERWjgWWDIQHTUOubafLlZt0k0
         QYqnKhR9XLmVkzf8UvVSvGNA7QCIYhsZ8H2wTZJnk0/VGcx2nCHchpciWFpFdmpH7AaF
         v8wQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898629; x=1799503429; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r3YK7+iFsegDXug0PLVw8oqvLD8KY9rcmD6jNjEZMOA=;
        b=W438B/C+bHvCYEsEsjD2JAxjT3PxPZzx/QdcZJ6hoTlyp+NOp4Y1ZO5ccyrRo2/lGn
         rE+Mx5sR6cVTL5uJqFt9cectZKldVdoGG2MVoXPn9WIoiCYcLCQzC97ixTcI0UKH7Y8v
         jfWI+A/2KuXgcif71eJCcRIUbNSJ70S/EcPV+A38zFTK8jdXDEvC2ANoGGMDSplDaksp
         Bj0D5awmC4lG9DCJeLdgRrlCasQnTfCvMPvboBm+IaeD6BUbcZ/r8fuM7kUypxk5WAME
         HDR1xXbbdt1GJSgjy5u+lZ5xDWHXi590PDzg0JcK7q2nRlIpK4FoKBSf9rDa2b0MszlD
         IjHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898629; x=1799503429;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r3YK7+iFsegDXug0PLVw8oqvLD8KY9rcmD6jNjEZMOA=;
        b=loTi/hpLo73pND1pPg7j43T/f9rt6Yx73ohpkrtjoI+M/A0f4plRn571qFkOZXaD0e
         qwd6pp5RBhjjdTfW6K/dszEmjE8LosZoiZ8afVmloRwni9j5EfFzSRWkoreM4TXkBLW7
         N/jcMrYsUiaKqgKeVep1j7P3SBVMcjqvv5bDxmltNvKPk/DQ1v3J+XcDbz5lofzJqNxy
         vImxY7sEefyIa5+3htSsBrG8Iulu/tf42GvH2X624LM8i7t2vjuSu3jcn2QztCO9OTLN
         lPXPFhl9C8PpFlj4ELl+L9qHBivEMk0kS8SpPnbpNbkb9fJEh+Q4xF0u8cwD/9hHhlEG
         Know==
X-Forwarded-Encrypted: i=1; AL+hErEbHsF61uiUYq5I1blKezUg1rtGYXxwA0rg2iKnIoNRVe1jDLlkgrsu63ENuEb8M9EEludtZb4=@vger.kernel.org
X-Gm-Message-State: AB4q+uED+QfXYPCHLUGIro4DQJwraPBze09rAFUjGlv9MkYMBFF5o3Xb
	77f7f4jHucXD5EaFsrEZ5JftXCpkpBrIDkwn6uhnxiQ2u8/zes1eXCMF/lUKQTMRRfIVnkkuOUg
	WTA97UQiqKdj9B9wT2yiBbxuJqt/au1w=
X-Gm-Gg: AZFdTZefh1tx4uVoY8+MtLw/1uIp7+FujpnTk26Z5eZYYMb+c+ID9M1f4vPiLy2HKJO
	8cOdXvco4NFtDlNn6IEIvX4HnQZOFLUCVPxLgdAq6+HBIeQnganL8rUqgtawERRZCJS4X0XF4S9
	PG+3hdBXrHYXvcMlluUtHW3fX6QgYN0kNL0J3LH7wsCZyoAMqMtZ05dQe7eFvzQfD8qa74mS9Le
	GMfoSbmba1ENjbri4Wzdd2lwAQTVo61xiaKrvGQ6jYwKGurMLeFGWdWFAj6XH2pdo0ZVwgCfLq9
	9lbnbck7QHhnOSe5twtj6byWJQVx5xj8m3ENgTzhG6JKJtfH57uO/bu04192bHSSfPvPsxyVSHo
	9V+DlIYocDLTc2zg3xFIFDWsqStHKYYAHLMrMW+AQa/yRCLGEPPBnkJccoQ==
X-Received: by 2002:a05:7300:6ca8:b0:38a:7c33:acb0 with SMTP id
 5a478bee46e88-38b27895efamr46819646eec.6.1798898628747; Sat, 02 Jan 2027
 06:03:48 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20270101-geneve_rx_opt_len_once_20261230-v1-1-3a79ca8aa0cb@gmail.com>
 <DO0NYIXHHBIH.XV49SJJR2FZ3@9elements.com>
In-Reply-To: <DO0NYIXHHBIH.XV49SJJR2FZ3@9elements.com>
From: Nicholas Dudar <main.kalliope@gmail.com>
Date: Sat, 2 Jan 2027 09:03:37 -0500
X-Gm-Features: Aa3M54pGIol5SobRb2z1MOQz2Q4WqPhDESEFhQUvQuWkR1xRzgxoR8tN2E9MlgY
Message-ID: <CAJZwKkhJU2HkrhwOsvMB_zN+57QRMQ7HhZo5noGObbgV95MbQQ@mail.gmail.com>
Subject: Re: [PATCH net] geneve: use the pulled option length for the tunnel metadata
To: Michal Gorlas <michal.gorlas@9elements.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Thomas Graf <tgraf@suug.ch>, Jesse Gross <jesse@nicira.com>, Pravin B Shelar <pshelar@nicira.com>, 
	netdev@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, Jan 02, 2027 at 02:45:43PM +0100, Michal Gorlas wrote:
> Isn't clone read-only? If the writer's skip unclone, then this
> patch only covers the symptom.

Yes, the writers should make the shared data writable first. Both
are bugs in their own right and need fixing independently.

In geneve, the metadata is sized by one read of opt_len and filled
by another. If the length grows in between, the copy runs past the
allocation. The caller already has the pulled length, so the patch
uses that for both.

> Could you please specify the which stores these are?

Both stores and their proposed fixes are here:

  ip: do not write fragment headers into cloned frag_list members
  https://lore.kernel.org/netdev/20261231-ip_refrag_fraglist_cloned_member_20261231-v1-1-8240cfba6509@gmail.com/

  vxlan: do not write the remote checksum into a shared skb
  https://lore.kernel.org/netdev/20261230-vxlan_remcsum_nopartial_unclone_20261230-v1-1-f032189e224d@gmail.com/

Thanks,
Nicholas
