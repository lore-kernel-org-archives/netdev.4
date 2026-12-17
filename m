Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530610;
	b=f3qCV9sHnMwTt1gdiMYNNijS1+mkxgTt+fXiCeOpvgTvbFhccnCNVgrGsVOyYBNW3gF7
	 RUlCyNpzFSs/eRKg3ArqStf8YKlqNuNUZ5ZBMtaeNik7eJlmrlEjnk97B6WQLn6JV3yta
	 1XMJ2GND8fbAfFz0KHuwRHU2xh807ZcId8tM+41YBZwgZLax3Akgpz8cjx/aMyuz8qJfM
	 YxmnS7m915e3nKwduD+FE0d5EFN7tv8gkA8+tv1DPk5CNw1a18r7LnhpZkWRXzXjmz8yB
	 yxVEPEl/UUN6KU3CKWg7cQfUCks9GhAHbf9fSVz4ohg2ZHyyB24EJJ6sLTrfkAXAxuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530610;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=PVTEAxVm0p2TCJn9bfarnX2DpggDhSS1pLi1OgMmIuc=;
	b=FgXOYZikUSIK4pKjqo/zqM+qzb/9Xg6SxMGOLkXOCf/jtS3Cb5gAGGp7FUPk7Lw5arAf
	 miJhji/Qd1CBlKhg8gbV/eQQmcKIKTxEELFdWPxhH0q2VPuZ5hCq7AzKHJGvOZ4xdunZR
	 CoMnW+kBk//cf3p2xWk36gOsPRhBUv6URjY3+J2p607eFnjts477onGjtueREBisCRPbM
	 oth/TAiYJKE3oLfMHjfZkHElbkWGXXolE5Fwdqnsqx4kpcAJrCG51OfOvM5NYUEwr+GxY
	 C8dlmaV60MYv7mAKJVA8ivtY2IHNCJRSk4lkZJy8Bqzm2rt8jh9bTC8ZiC81BgqCSvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F8D5606A32F
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:03:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F8D5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57f046962e9so670014b6e.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:03:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530609; x=1798135409;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PVTEAxVm0p2TCJn9bfarnX2DpggDhSS1pLi1OgMmIuc=;
        b=16c0czmLCtSGhuhAJqaOYOoGMee4lAwM/VeIcHmvo53S4tIQA6M9NfLhvDkZQXe+/X
         pzHf6FQJX/R5dQ4XnFlOgJnOWU8xTbE1whN3jr3yhVk5ykLFC8xSZ94vwMaCec/FkY7a
         bodFBnhl/SU9xpnnPPLI6IfmGXQEPu6CIabK2jQPHM/u/K1SG1CPUApP17mY3iTq28m1
         sBq2rrMkBk9L9h1X0QECTs6P2AY2S/m1aZRHaTtIDKCmH0DrS2pCJcDIIuUp+8XoP0X0
         VrHOYakpfHFgZ9/Ph8XE19Go0nK9Uw7Z1R8PAc8GrBZZnni5259XmUo66DKFP0ZGPeBe
         zSSQ==
X-Forwarded-Encrypted: i=1; AL+hErGv4qXNFJ+tnMXPdRjddTTYGMZcem4d76AUpEapnsRejcD5UXlHCnrUcBcxSmKcmDr3ms3TaD4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFElsmaFvNztRuorffOxdhXZGXODpYzlgcF8Uo8exdQcQwhq6Hc
	zC8XQoJbA9urODfbhrsY9seM+Mg3tk6aiaYdM9MMDJM+FhgUl6hrvlX4x3FgStv8fcbrux2RF6q
	gjLwNrZ2W2Zkkzq9399z5J6kJoauaFLpArdur9rX07TPWSKJl1Idm7laOxqU=
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:50a0:b0:580:3771:bd3e with SMTP id
 5614622812f47-5826e98b69cmr2059004b6e.4.1797530609339; Thu, 17 Dec 2026
 10:03:29 -0800 (PST)
Date: Thu, 17 Dec 2026 10:03:29 -0800
In-Reply-To: <6b21a498.de89c5d3.17db57.000f.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2423f1.85da8077.280ac3.000c.GAE@google.com>
Subject: Re: [moderation] KCSAN: data-race in dgram_bind / dgram_sendmsg
From: syzbot <syzbot+ea5147c96f50d27d3f96@syzkaller.appspotmail.com>
To: alex.aring@gmail.com, davem@davemloft.net, edumazet@kernel.org, 
	horms@kernel.org, kaixuan.li@ntu.edu.sg, kuba@kernel.org, 
	linux-kernel@vger.kernel.org, linux-wpan@vger.kernel.org, 
	miquel.raynal@bootlin.com, netdev@vger.kernel.org, pabeni@redhat.com, 
	stefan@datenfreihafen.org, syzkaller-bugs@googlegroups.com, 
	syzkaller-upstream-moderation@googlegroups.com, willemb@google.com, 
	zhangjiayi1014@gmail.com
Content-Type: text/plain; charset="UTF-8"

Sending this report to the next reporting stage.
