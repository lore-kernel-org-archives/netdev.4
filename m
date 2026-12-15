Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300430;
	b=KRnCDYepWSLxOziesEnZfza9lx0DtqTbEVOhCBn2FhQyASl2lKDsHnhHiZpCcGlURd7B
	 Zh2Ewx9fi5EAQZDv/VMtK3/v/YAN5bh8glI53ho+lPKEOZTiLZMfLW8MGf8AyCuei28LS
	 bXnKlAo01QqjpRr3p7J0NApY8eGG1xg74K4xw5DMapQqOj5wkioHhQRDE1AP2tN38Zy7f
	 Uyd7rNKsnQFii8HHkcjKe1pDA/VHud5lrbZu4YlgsbAYFJjY3EH9ldsp32zqoG98wO2KZ
	 kfzGoW585GP/e2am0GT1n913FuEARXX+gKiHbNRzT8PtnXwmtNeToA2ssb6KgiYgpeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=3WTLScmEmmQwvV0OeT4FyskU3Xfy4vr1kjanrqlMPIc=;
	b=oux91YiBHpQ3jGwdbxRDSU73vhZeuvulicwYQD54LU4chdlMDsNMBzuzpxIFCJvlc9b1
	 i3ZTy7eQ0Mf9J8VSFuJEq/Z3y2blkS20y+j24IcDnM9zps7vea0O7DFjfuQBM6oJgM2ef
	 dSJIBwXjjJOkXbFOJ4nsPZ40ROjZ52XlQUn0CoGXixCUxWLiuHbP3TdYlar+0Z0X9qW7p
	 ka7qPLVJgDWDuOVUYsbKzzSGas31B//WyHpxhf+nRp6tHWYUJK1Fu7K2J5w7P0GYxJVQg
	 SctV2AfCNIkk9bxHTDyF7pFMsLIHZpOQsdOkgx5/yPswmZYsR9REsbHk/UpdYuvbnvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YGbV/8e4";
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F1C606A321
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F1C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGbV/8e4
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0481b35c9so1832625ad.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 18:07:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797300430; x=1797905230; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3WTLScmEmmQwvV0OeT4FyskU3Xfy4vr1kjanrqlMPIc=;
        b=YGbV/8e4emduP0iqJnE+hvVFWdM5FR1oG9c7y7XDe/w06w91pL59xmv4gMXcZmi1Ex
         McEtpCfAFf80gdOWyoRaj3eo78HaH8EChRu6IKEHiU/zKBc9XE6/IVIFTw2qRf82vMVl
         l1GoK+T2OYosrAfkLb6mARWfetra9EMRAgr1eDEpvkNxrp6yg6SPz0XxqwA1Kd88K3rZ
         hPJNepZlzht6+R2ZUFK/Ckx3pprYUu62bMklmQ+BrxZx4KxlM+YejtjCC2GSN44At3/X
         6+/dUfSTWD/doI3e5I/yNMTqPzXiRvAZX7f/Hk1vYBCZbyiwHqlQjpHdzZqSRdy1yKhh
         8KAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797300430; x=1797905230;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3WTLScmEmmQwvV0OeT4FyskU3Xfy4vr1kjanrqlMPIc=;
        b=v7coX/awsM9F3sACRSK2yFJhTtuGVncTO0BePS10/S9uLUzdxdi3vo5aqmmENoVQz/
         zspqMT2QavQD3cZluMjJ3TBEIwGMTdrdloJ81lCFL6257l0zYxkpM/nd9Ck4eTZ+B05M
         jGHEVxTzn3FwIRzRPQYSzYt4yyKlsiXTfZoS2JwUeZMAnlF9MZJv61qfO+cYfy7KApN4
         DYdiaemja+PZGRm+IANnpGQQuz2JprSuI4CJz2iQUnB+Lr2BQ8UVui88XNjijmrb88em
         Mz98f7EbbXcqijwR2Q+0tZPzIR3TRoAMz3FHygl07GGCPG0M4n9iVxztOrgXp9LZ0cY5
         MNeg==
X-Forwarded-Encrypted: i=1; AL+hErFidpYvbnXbjdHE8rhkjr3Wj0Gr4hERgBxZX1WD0qixzkV+zpsNJEevuv5qLmsemch0kT+j7q8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZ5yoXwMXAtCAIQ/nvM3PvJ9keq7Sfvhmu7+FXm+KjmLLhHtGQ
	zZZfy3mE9xNRwIWXd86bmrU1APUfQQRdQsYreFYuyLXYSTSrhEBUKqWH
X-Gm-Gg: AZFdTZceJqh5lJkBtncUW5AaJeg1b/5T+nCKNjJM9YpOdlNuKTaE+Kru/SnzhpBhE8+
	s5t3Ew+UzoTCQFEX7BodMTJ5cJFIwasc4+7Alo41jbT4dtzW5Lb82AeVibNXPQ6N99/G0mIPgmr
	vHowuLyB8eo8RqkryOCijK7yssBM9rNGkfmQVi25bArg8MWh82lNzSoEotjDBFMsaozUz1U9NyI
	ZkizUq4RZTKUKvELszE8VHzUng6ZKLjGogIEhMOHKDK5Mm7ZBOiB0V/H0VZ9D033l4eZyWidRfQ
	Kpz/zsTPBUaiLGJKE6ziTdjjOFThD0bZ6tE/mtz+mVquOpP2eWTrbK3LX/jdLYx5ni+9WIIBlNN
	qIaEPa3upu29stsjhA+AGJltcgBf4m7zOa10U8EmKzcbxFtgaJXLD6ssNedshItW9qSLvjOKJvw
	AmNNGRYOvGHQm51wee9jnIIlHm2DoVWTRmhPC9r5+MBAdgECtqDs8Xn3n6B4B0yCK3Q+QdLnuBy
	NGsN1IJLtHPsw6Ak9aOjuFIeJ0RGoC2nGf/r6AjFeOyi/Bxbg/W9YsZkIUiLGhqjYXTT2cK2FiB
	0dVw9c2bos7WveKt28wZuuw1FVVUeHp9fwWOiI3N6EIvXIngmOvj6t58VQ7O6ah4+33lonUBgHY
	3UMb82j0KoQLAkBdorLm5gNM=
X-Received: by 2002:a17:902:d541:b0:2dd:c053:82f1 with SMTP id d9443c01a7336-2f5045b4b69mr5423205ad.40.1797300429569;
        Mon, 14 Dec 2026 18:07:09 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc41f3sm2169965ad.59.2026.12.14.18.07.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:07:09 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Wei Fang <wei.fang@nxp.com>, sashiko-bot@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Frank Li <frank.li@nxp.com>, Frank Li <Frank.Li@kernel.org>, Shenwei Wang <shenwei.wang@nxp.com>, Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 2/3] net: fec: ptp: guard PTP register accesses when PTP clock is disabled
Date: Tue, 15 Dec 2026 10:07:04 +0800
Message-ID: <179730042421.1585171.5109860646130177797@gmail.com>
In-Reply-To: <AS4PR04MB9338ADECB38BC89B9337DD2388502@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261210060936.3482778-1-shunsheng1218@gmail.com> <20261210060936.3482778-3-shunsheng1218@gmail.com> <sashiko-outbox-262634@kernel.org> <179705635064.412186.6531354615323492317@gmail.com> <AS4PR04MB9338ADECB38BC89B9337DD2388502@AS4PR04MB9338.eurprd04.prod.outlook.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 14, 2026 at 07:05:48AM +0000, Wei Fang wrote:
> I think this is a false positive, the stop mode is related to WOL, it does
> not mean the registers cannot be accessed. You can refer to the patch
> where stop mode was first introduced. In that initial patch, you could
> see that some register access operations still occurred even after stop
> mode was set.
>
> https://github.com/nxp-imx/linux-imx/commit/70f96bd563cdbf0b7df2d6a5eb4c9fe0006c1bf2#diff-56c5e1f258ad907c2a262432b95e74f7c8d0dfa4dfac1e2d29f6312ec8434d6aR1232

Thanks for checking and for the commit pointer.  I'll keep
fec_ptp_clock_off() in fec_enet_clk_enable(ndev, false) and leave
fec_suspend() unchanged.

> I don't think it will cause a timeout; otherwise, it would be a hardware
> issue. Normally, updating the registers only takes a few cycles. See the
> description for TMODE field:
>
> Updating the Timer Mode field takes a few cycles to register because it
> is synchronized to the 1588 clock. The version of Timer Mode returned
> on a read is from the 1588 clock domain. When changing Timer Mode,
> always disable the channel and read this register to verify the channel
> is disabled first.
>
> We don't need to introduce dead code that will not happen in order to
> avoid Sashiko reporting some issues. You just need to respond to
> Sashiko's comments reasonably.

Makes sense.  I'll follow the existing TCSR readback conventions and the
TMODE synchronization requirements.

> Please wait patiently for netdev sashiko's review results before sending out
> a new version.
>
> https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210060936.3482778-1-shunsheng1218%40gmail.com

The netdev Sashiko report has now arrived as well
(<179723042794.3136.11401010496797351553@kernel.org>).  For v4 I'll add
the missing stable tag on patch 1/3, and I'm currently evaluating
dropping the fep->ptp_clock = NULL store while adjusting the PEROUT and
perout_timer cleanup in fec_ptp_stop() so all teardown paths are
verified before reposting.

Thanks,
Yaohan
