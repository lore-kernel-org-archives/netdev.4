Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901963;
	b=K9DnUsMztzetILf6tq84/d6bSeWgOEzplRPE9E9d/Dr4ssR6iWUDuVL7Lv2k38xqREms
	 eRUMgAdVNAFyc+P/pRXu/1kvLK+cj6jE0UsLZhjuAZ2Fvr+6O03WCr+59s9j2h2QZsu7K
	 NdaVv7nMwG58pF7DWGYrhy/ZjrwL4hhJxk3STW3epq7YU4It4Cya8a8AaUR/6OsfcmP6D
	 UvgAfEkpEfToZa5Fd/DywoOCC9UzDEMth6LoPz5CZZHTrmmMI4+Ed+DRJaVMHiu5t9Ayp
	 DGUX6aatwu+t0HLiKlHbQmXdbE5M+phGfmj07ZlIopDWJEcfedC7P1OsZsz/jQYbPEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S5EG9vT2tovQImCroeC3D9ra8mh8RWALHvwarw49xMA=;
	b=glo2ZtMJHb3nk80lymNnlPQeWhVPgeHTsdQ+4qvs/Ece7d/6Ppmm463jsCXoB40DggKc
	 SKXQ/05tbucC9c5l0O75b2DkmCdL1OWPklKBayqX3tPuzfhi47HIhbSY0anlg78zdFFc/
	 lUsjCAls1MlaegvyJjRKxYWiSxK20POcwq5wQsd/J8wTW79STOrxKkQMI5IRRlXVLSgK+
	 fVmVppnzB/u7YUqtfIMZDNdSIPmrI1S+QCtZNjnFb1g8iOfHNWtiyXoMJ3LPtqBNHiWAf
	 sXH7HKCpb3OAN1ByQNcRLXP14jXn85vervimlVz1rr4BdcuAPfqTxI9P0IHQV0A1x9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QaQ1tmt0;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98296606A325
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98296606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QaQ1tmt0
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so5086101fa.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 03:26:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901961; x=1797506761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S5EG9vT2tovQImCroeC3D9ra8mh8RWALHvwarw49xMA=;
        b=QaQ1tmt0DYy71PFKvWPHT6pMK2KP52PF6FXIFRBdCITbdpqo8nnntN9L8texbffdXi
         RQUqAHhxu4PKNkQSRMTRadO2IUkVqtF2ox2KRlvoACdqCewsfME4M+PH0E7NkCM9l56r
         yiE+AA9b2mdq9hCPIBvEx5+DwfNiVfsQ9CyTADzGlkKIyjPAsECeRBL5G5DglclADdI3
         Hilhig38zdzJDg/SX+lS7DK/IdqQb0nFrH+FCcqQVHjCN+ZwbW+W5EWXbDaXV2yM6ODA
         mmuQhQEQOEfCDfnf/tnKTLJpvuhmn9GxoPS3BL0RdbzKnj3eZHIxJhnX1Nry0lHG0oEx
         tdBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901961; x=1797506761;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S5EG9vT2tovQImCroeC3D9ra8mh8RWALHvwarw49xMA=;
        b=kTlFnAOM/cyaOaBKhBGuuFwMH1ACLH511NURWw6h32bcpi5nAti3gbkER4pJB3lhiu
         LbOKMAZBCm+xk62LcXi80AaKDOQDutxOY6KXSAc4mfkhwnSWfI9QMLed5RGcuX0/Uhyd
         7cZQfYnZK4mSNt78q1UbJvvIxrw7Yk8CCiFTEVRYR+hh0KG122XLNFUNPSdcBUVLWqPV
         vtYH6WbFySA8+uBS9ax5tGiPpXl5hrl2+IfgRhYMywVdTYT1AmzZmQPjVOQuWEaiUAxn
         qCRvZp2CEGC8BlUoKxvVcf7Tuwj3S1XpPAVrT0hLO3ZOZ4d29rqwcntC6/bdwfRY43mr
         dblQ==
X-Forwarded-Encrypted: i=1; AL+hErFq6nZkAVNs0714566mp9XyfJsMoYdteFvInOlTowtdvOSrMdrXXOGA6GB/SVSbD6wXvak1ilk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGb9B7SrjC6fWzuYhfUQUx1ZRQAH1CyOXnmBFtYIWILyAU1JzZh
	F8FGtea2/qxzQJa87dR2QwYewj8Npgka+9QfIh7YLVux1/NwF0weWBS5
X-Gm-Gg: AZFdTZfCeGX4i8eKpRilG7sMSwGhMl65rjKT4//fyUJKjstCtedHNJSq/wpXc9N6MnD
	AI74woD/65mvND/OsuBJuasaLW8qFXv1sy7KSDnFegBlh+kMj25lYBm9o59d3G3J+zDve0dgEOu
	f/NeAmBFdilU9qOfEx0UtdQQyi9NR7iANuxCtNtbiU+N5jfFB6WqL6XrSNKwe89Clr3+m4hGqEU
	x/5igQ7OgKZOtjLbeqD8H8DSbsWkMw2LMzEVOmsHxXMfphQHow/fohIsL/0igmFo3zKMd3PlLRT
	5i++HHp4v6oBPYpblj6zyPnmGKinf52b6cZ5gLAa+UdxNCCkb0uTCscumc5MS9p3G6Ug57pDuds
	mTsXJNhAcu/CmZDPnfy17wKEWz+VyooPCDFxUXL9dVEiy4U4Cu6+DCJ8UvxHXCiT0QqfvLpQ0BU
	5gT1Lz+9SDmMLu9y1X2xZXnhmeBekBO5HeyreO4ur9KR4aRO9cWoToBX+2ppesCUrLQE05u9Iag
	b3GwfAPKVmjhmkrPw5ytR19Zvyik3E6sXbSxw4vVV2oyR+zEGYVFLuDq7BZFle9iBTwNxxj/Yx4
	cs+TIetva3P1iYMnNEOHeVOK8oQL+MIofCppC3G1+TnOaHOJDEuFMUMJbpMNflCJEJgoOoCwXoT
	XoWEWDOcaRDY7dcdycnGL8fWBPz9DKdr4TFodoCjzb/0s/AblWj8W3b0p3w8658TMI/6VntP0Va
	gjOZ1RVOqp6StNGC1IuApNuKrMeSmmbqQgAi/76j4TeNYDxlqUNjht
X-Received: by 2002:a05:6512:3d0b:b0:5c3:976b:7c17 with SMTP id 2adb3069b0e04-5c3b4ba91ccmr1474820e87.61.1796901960402;
        Thu, 10 Dec 2026 03:26:00 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b045850e05sm11167651fa.14.2026.12.10.03.25.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:26:00 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	netdev@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH net v3] net: qrtr: smd: hold packets that arrive before probe has finished
Date: Thu, 10 Dec 2026 13:25:07 +0200
Message-ID: <20261210112507.344709-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179686222103.3148.17843392689302248869@kernel.org>
References: <20261206002248.1636316-1-gabin278@gmail.com> <179686222103.3148.17843392689302248869@kernel.org>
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

On Thu, 10 Dec 2026 00:23:41 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Medium] Could this call trigger a lockdep "inconsistent lock state"
> report?

Agreed. In v4, probe passes the held packets on under
qrtr_smd_held_lock with interrupts disabled, as the SMD and GLINK
interrupt handlers do, so qrtr_tx_resume() takes the flow lock with
interrupts off again. With lockdep on a Redmi Note 5 Pro and a test
build that keeps the drain open for 1.2 s, so that the modem's
RESUME_TX arrives both through the drain and through the GLINK
interrupt, v3 gives this report on &flow->resume_tx and v4 doesn't.

> [Medium] Is there anything that bounds how long this while loop runs?

Agreed. In v4 the callback can't hold a new packet while probe holds
the lock, and probe drops the lock only to sleep after -ENOMEM. The
sleeps are counted for the whole drain, not per packet: at most 9 of
msleep(10), about 0.15 s at HZ=250. So the drain takes at most 10
rounds of at most 32 packets. After the last sleep, a packet that
still fails is dropped with a warning.

> [High] This isn't a bug introduced by this patch, but the new
> hold/publish scheme serializes drvdata against this callback only on
> the probe side.

Yes, this is older than this patch. Murali Krishna reproduced it and
will send the fix after this patch:
https://lore.kernel.org/r/20261207061625.364368-1-muralikrishna2444b@gmail.com/

pw-bot: cr
