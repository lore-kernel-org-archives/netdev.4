Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798564736;
	b=GmwOsHKH8z/2786qz5L6APvGnuGnH+yNiPfekRpJ5OqngZGmWuxbBOUMv1bK8wsoCA5W
	 ZqWPOXSlkl6rfPbetFo9UDeg8SsGMvVcwHseX9gQPt/7JDko9Yl4xq1LS2D+4cJLs2rIb
	 K3bFH5xHLD5RjWP4Z6HoHPJSy2BCpF4NfBKU5vBDodAgE3hkYjagN6eguTRj+XRGm3mNc
	 x5Kklk2QO5gS52jojAWFqPIrLA2O/Xhrf8eiprL7sMGW5FP+PThY9XeMxVpLfaTPS1uK3
	 nHVl9MY/Pqn9Ya8oDnlz5oBoNSpipPJpcIJdls5XvM6x3Spqp0kOuWB3JOAbnS9vQNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/rFIlFt6jCLnjn1ZjoxvWyywnshquwG60Z0n9tpTNEc=;
	b=0MM+xiRSoyIqsowk+wBN/5UC4n3nSIJOLLXdu9ZwmAZLlEu0X0anJtZjAqhCOg4zVqA5
	 xENkAE+sN+bwKUzTQn4kO2bYQNs3R+13oHazaz4KaICRfRaCqFSFVWzO5v7R90eaDarM7
	 dYHkThLfeXl1VfnngIG9TEvCQZ9iBIE63vtpvQKvhtQ9ueO/EsvF33hXTmjR2ufD6ZHHg
	 Xvxc0l7u3aB/jG0u1R9K3L1/MRjh875DEijJlzlL33Ds6NzH7hYZKFg6UyfyHQVeoLB3w
	 b5++HXDgyzpl2+vPwl41Q+z6bk+IDytrqmHTkHoZAbd8eZKzAcEpZzCQgEUuO7Hp9Uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BiEDyxfU;
	arc=fail smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B9EB606A682
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 17:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B9EB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BiEDyxfU
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-681f48a0295so4505231d50.1
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 09:18:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798564735; cv=none;
        d=google.com; s=arc-20260327;
        b=cb6GFXbJXrgHGstFDeWMUN3EIcmdEMIQUE9VyBZMStLn4ct84SfhCeyAapfpolHLOs
         u1mFbZu0/BPLpcY/pOQi7flkb4Pzg/8UB8FvbBspoTbE9tv/8p8mRwwEiiRl6ucD6e5b
         OtXBUmWAVE2h8eeSXBR5sC4C2A2KXwPYR7ccPnPV3gkiBJjojQm24dFcfFYl69J8/bNf
         M04w8HvpC9P9R4d19/RGdd1NLCbLeKHwEpNSsWtToQlQRdyACmEN1BpTrexAu/De/KMg
         RD85DFVW3BZQ91XfHnyjIlApLnL21Hi25vvdPjZ9omxHpA+ECZGo+8Cxisxd8uucSHqU
         JpiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/rFIlFt6jCLnjn1ZjoxvWyywnshquwG60Z0n9tpTNEc=;
        fh=SHvXvojY6aQ33T/vg9TdNNLjHReg+bT2VC37lR9NBKw=;
        b=Fb06UT25EnUykRlCFlINqjmDJCudiCwKHIbXdqecNboAKcI+w8rEtSW6M4SCQAOqRF
         TJfKsWIBqDM3jnPiouVc6OaR22rraXtMDs+WmIDzT/g+KSz2t5n0CayvRqDVtIYZf9a0
         okFddkffyMGynFyZ+03ybkI6/hVFhT9eAt6hsvakNb+OypWpqjzxdTwOLY7/n4Ex7RZJ
         wUkKphTanLa5YVr62eQDUFK7XZDN5xTae9L8JXbpogK2myW1hGt6n6e2bk+AYE1zioZn
         R7Y/OywhT5RhRPBdeLAGDXeQFlIPhPZan74uQn7u/P/OuldAG5zcYEZBUG9R6KbytfIs
         TObg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798564735; x=1799169535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/rFIlFt6jCLnjn1ZjoxvWyywnshquwG60Z0n9tpTNEc=;
        b=BiEDyxfUl/mST1q1lLglLKWmUCZiGKLeWjJUzYdBtSJBPjRjvVPAfvTVygycvUBfho
         I5nbf6sW/CKDcPLYyYCMdHG2vhY2PoPrF4YtN5/0DSeuIcorFmYLuM9gQjN+SKaY7FoT
         pEp/4KKeQdpR85xNkUoiOVo+G/ScWmpSnQVJqItLHvtBIDUyhY869vI267o/RBCfFbb3
         tv/r3ywLA2qdeqGGYk2T6QMhdVfmmhZ7DztDhB+GGnrzvKPs5mWhgUt9w01+buow/vYv
         gnjh521PXDhRAGazHncJ2pCtPxKEM/6VEJtsRdiW+FNFZ7UfNQPUBPbC4xBc2mS8s/DX
         qztQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798564735; x=1799169535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/rFIlFt6jCLnjn1ZjoxvWyywnshquwG60Z0n9tpTNEc=;
        b=rIVV9Uw0xvT7DP2ggNCsy/kd3rGVoBGVyg1ScbIZZ5WSJ/BFatw3ZUmVugCgg0TRjY
         zgmP9oaW/djF2OPMQ1c2mklGsYlHAhWm2YvCVaLucB53PlahG7s280hLAfyV9SDjFHhk
         tvhQV58LjE50WEuMkk+qdKBbRHzPUpqBpTRFfGYkjHd+koXBnPdV+aqfPkFNhu9t42ng
         bzvic2np3DKNtqPrf6pLSEx6BxrCJPxNANZQc56fHj4GyO83vqQ+Ns1JRmQX5MbHEv8M
         pNpCov/SbrfUoVSoa0SftShKKkZ1eY0JTMBIYfMBay5tCFk439glU7OUZQhYPMhp8ZIt
         UrIw==
X-Forwarded-Encrypted: i=1; AL+hErEi2RxhSOAHr7hEDft0D6pgp01WbXlvPuWpXnoeOaad+K+KT9s/Ce1XMjSW54d3IRzLRuvojjM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuq2rfN0JjZUWJ8DjXKO3rsHlQ/b+pSVo5ibdvq1ddcroqQ7VL
	lzZ++n6wCbkErL4wUXWqifBv/Fi1VGz3tAzSt3/+cdAmguPDqaGsSSc+kZSXhx928KCJc7+mL9O
	ASzO5POOIcXewqlUoxKFCkAfLVp08CwU=
X-Gm-Gg: AZFdTZd35NpYEmRx+x3hjKk7iOAP9mw8UTtvPpNXaoJmZeKsDrlO+AQy5ZRXHzb+SIh
	Ty10TFJzfw6K6ZMoVgHKn418akb870mlIL/X/teE/lw/9K9ZM0FomBYjA1cup/sTYYOIi3d+0P1
	PcGDlqxOnB3IKRKGAg5JlkPfNTvo3jFZN2yu7UW35lkulQrgocHHOUcOJW3HODfetB0JISEJV94
	ZZsF3VYlk9C5sL6MNVD19uALh5waimvAb8rBCimyFrSCA72GkX0eUFtrmuZGyQwrommFO1G/tE+
	Qs+DwrKtnouvnm9cmlmM08iFOyonoQPY8u90pqJyFDILO1Zjb8usRmtPj8NuABNFzXSo9QtRMJo
	o8g1I9hwD3/5ISnaEIO13eTUfH9/W/FXH96QAOviNhB1Au0JnTJkF49YIPlJ5v9h0CFPMtwrICy
	RCNhzJdXDpSNJURFia4viag5B6Td8cAGXy32yg
X-Received: by 2002:a05:690e:4812:b0:681:f5a4:c278 with SMTP id
 956f58d0204a3-6820eb78772mr3558778d50.80.1798564735487; Tue, 29 Dec 2026
 09:18:55 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227092827.19088-2-bestswngs@gmail.com> <179855814569.2435140.6550107355122681933@kernel.org>
In-Reply-To: <179855814569.2435140.6550107355122681933@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Wed, 30 Dec 2026 01:18:19 +0800
X-Gm-Features: Aa3M54rBjAbUEy5WnmOlOtx2SHj5P0cLwNJFNmx3feNyzJC3DYiSBK4sN5VI_No
Message-ID: <CANgPUi1Rb66FPFFonvAAuf1Y78BPBBZgGhHiDcBHHVuX1iZojQ@mail.gmail.com>
Subject: Re: [PATCH net v2] netkit: limit IFLA_NETKIT_{HEAD,TAIL}ROOM in
 netlink policy
To: netdev-bot+sashiko@kernel.org
Cc: daniel@iogearbox.net, razor@blackwall.org, idosch@nvidia.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, bpf@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, xmei5@asu.edu, 
	stable@vger.kernel.org, co+388b6aaeaf83499b@bugs.sh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 11:29=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 2
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> New issues:
> - [High] The fix caps headroom only when it is supplied through
>   IFLA_NETKIT_HEADROOM at device creation.

The bridge/vxlan ratchet is a separate, pre-existing issue that also
affects veth. This patch only fixes the unbounded
IFLA_NETKIT_{HEAD,TAIL}ROOM policy from b9ed315d3c4c.


> - [Low] The commit message says an unbounded tailroom "forces up to 64
>   KiB of tailroom reservation on every locally generated skb".
> - [Low] netkit_policy now rejects IFLA_NETKIT_HEADROOM and
>   IFLA_NETKIT_TAILROOM values above 1024, but the netlink spec was not=E2=
=80=A6
>

Daniel, Nikolay, and Ido, would you prefer the rt-link.yaml
"checks: max:" update in a separate net-next patch, since this targets
net with Cc: stable?

Best,
Weiming Shi
