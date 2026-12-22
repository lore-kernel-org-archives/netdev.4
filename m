Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797952406;
	b=dC7NYDTlld0uKzumll67VX8MMcc2YsQrzQq46x2kn6HiuvUKngqNeW1CPpCDpC3zfvTH
	 sWLch5xFbHzFCsCyXSrC11QwnwpBN9904jl8mIs52qviwJoDNM0V157GDUQs4uM2A6h52
	 WnUMJrCLSRbPbgxvplYOYXjbyxzDnrc6E0AZb5DwAOU3qMg5QGBib0KcDOFWJ/pibLXVp
	 FsPLOGEpmCZ/fq3YECiNBDHBV+exskbEkSA8d7Z3H4h/n4iaLJUooOV6YTRd4n4MslExH
	 CYl9daimXfdShQ/tc+yfVNBjYDs6Z/N5AjZt1la1TfTOBpLsfilyWc4i2ntSSa4cJOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5wVrhpxxJXr1lWu/gZCB66yzJssV9tH9qv3GCtXM8Bo=;
	b=R68ucFC49yGo3Mv0RmH0KEUBRVpLD8Ak51BaY4l/RLXtqjJyYEuwzXa0/tMX4SWAB/eS
	 xqD0V1nFEdparSQG6KwxkCc+bx4ToP+30Vld56kM+5GkFuAG2aIaJk6aH1XX3Mq4BQNRa
	 6gSBEZj50XzRyobWAd2ySx6aRUD6ZouylgTJipCUWbxA+OWdxfCoCLSp1H4BOE/lgvvwa
	 QYQ+wN6LXOaT3dj44LRLha30JzhoS4R+/aYC7Yfpb4g9WV48DU6jprt8c5U2T+I8KoQg4
	 WZrezXONhMiEn4fk8gE8Eoy92uB/YSJcv+jh2kK5QS13yi6mICqt3gPBl1mztVJ9XuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VaMUB1jG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 106B4606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 15:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 106B4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VaMUB1jG
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f0390b0faeso479916e0c.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 07:13:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797952405; cv=none;
        d=google.com; s=arc-20260327;
        b=onoHOli0XCasc2oTMbFbzEo03uaKrmI4uasrtPcRODcJlQ/VKheBv+Rx7cR6c9+YGR
         uvb5ZRFfeOxr4IHQyHm+3us+ud2y88ZqHQMQ2TmG2Bov8/NfQhxdNi9qv3hxYm1TPbNK
         wGWNGKkjCjAveHKW0HE7+bZytKbIvrtvigFRiMw5bO0mH91P7kjjRxu4kJFRpt1W2NFT
         /dwTwHcQmUFZT49ScT+Bfw8SnqCFIX/XsSsCG+6l0EvRnXhFanxqbCwlu/jUwUkQ6GYj
         Uzx6OIBwxBkc8pnc6KpVLAnTBBS9RMd+608TPfVJ3KAPMeR+WD5BLo0hLi156J0CUocj
         Hmzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5wVrhpxxJXr1lWu/gZCB66yzJssV9tH9qv3GCtXM8Bo=;
        fh=6fV6wv1BX81tdaDKSTDs3sEDwssnn45dJ4Hc/bhYMpk=;
        b=IcXdFS8KArLu/4XrXpMsF4b6gafDCCZxd8SUO5XY1SFh4z8bMLhy7k3Va0AxbE9ZWe
         YojO2UuO3+/4vvnT1D3wjNQq3s30TCWKB1Gur6ZFkJk2cF5ZurldWlk7Ite/GNuSUt0+
         tKdqn1FteT5i27wfCJw+h7CtFlNeAUrbX2ENwGL8aJkLQBmF6RleWNna2ujRJ6xRLnMB
         oZ1PS7uLPeeW4XoUjc6ooa69EJY7tbesVHIZACHIjxD+V3hLeTKnWj7cFQZxnIq7tMKq
         OGjKzQ1KAcWBRnJGtTVh8/YLTGYrGTp79YB8IzNmWQao/2LGEVYu2Tq68qF9/9W3O47S
         wMvw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797952405; x=1798557205; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5wVrhpxxJXr1lWu/gZCB66yzJssV9tH9qv3GCtXM8Bo=;
        b=VaMUB1jGABeKP6E1GvNLntnB4m6WHFnOGs7hmbAjrj+f7OTRbwCX8a33E43wYGejai
         3Hz7yusvLekZhl42ovsoyZLqxKjRFSqrU1L/fNkwW/w+z1GoRx4/QVPdcXo6oznIgeI+
         L3cAaqyS5oTqDl7BQGR1AaO7RHyA4cns8fCyMvdzd53umpIUV0aiHRrvm1o2IKt7Jlsh
         wUiQ8/d2GXQmG2QI0+g8gowgIpF2b/CcmGt0XB0SALrkMqD9G3S/D+0qN2WVddWoVSTE
         jYVaTLxhCej0DyjardVY9ttKAI5LbatPMbQTKqV2uaRWA1NJ4XqCE94t7IPyS8PO9UEa
         zB5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952405; x=1798557205;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5wVrhpxxJXr1lWu/gZCB66yzJssV9tH9qv3GCtXM8Bo=;
        b=Pltx+ONS4W2MfGHkhuADPw6nA2UZHg0BmK2CGtDXctY9fEA5jcOq/LCNFkv1EqpYt9
         nRck2jyupZjtRwep4KejC7SG3eChdGF/fvWM2YTTBJCo7dp2Zhuux/UcxsQ0KCGTgbED
         g1++xs6K8Agm7M2sOfFQ2+nkElsnuE7qE9hoC1rFAguc+N2oE8fyQ+Afk+vJbZ3RjWIg
         rTnZxZgBGsNFxWpQYqwBeht12wgr2gayyGXHBGtqMwsqhBjWtdOj5LpE1YW69L+/ENJO
         rh3JUdemMiGBGyKfPWMN81dDAMKct0kwAZ1oWiQwaOXQ2D9exTReyfgegU5YjrWebyc4
         vpGA==
X-Forwarded-Encrypted: i=1; AL+hErGM8FbbDgJUEEerdiFfa6ORfssrKIyCqfhnmnQNKa2c10rAmKyrrSc/1+/v80x81ohEfLJBxMU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPpH1eoT07OnQdkBM+3FxEsjzANSxo35BiifgG9RwBuBrFcrOX
	PscX+DQa4pwFzEajL1gqF8rybPt9dIdS7vbIOcjO2QiNhJIRKJ6HKaDAId1rduhJQqlAP1fvayO
	f/Yg6M1PwlppXeY4Cch/xF4R0THprUPg=
X-Gm-Gg: AZFdTZfNmaK/nBAr3UO/eybgeLiR1G5QGVnGvDvNMCbof+/QKMcpAf2VDv+3Qd5McEv
	/vzy6qoiuQbyBb82/hqdEoUvo4VbHw6ewemytrY5VZ3ToV3w9KZGJilEMHHcdoE3PI/0CgSTODf
	Pq/rziCgggkZXRE9S7baDKjU3nIkNkTu/l1bJW3digYlD+7UmKs2Y/YE043GG/Xko+Ob1+GUlVO
	XWtltZ90yPckIfs4XuHBSRKoNt5vtZmSy92ln9dqTzMyHwovGvIZFC6wI8tLW5vtTGaW2dkCnA3
	jJXt6IDixvROz501BFuKXZCDcQRXeftL0iVg5x7CeiUFWWifiD+3kxO0wobVfzak90iGuhQQA8U
	VM8YtRr7AIjqGHNVg9U4kWcrhk/vo0TeGDJS05hsaHEUKJvW+OfQxyDPw4a3GBEuz+aGSt7gPZR
	lVPZaTjzwgaGvpLUxiK59f8QElAuQe95kKVvIuZP+wzCKn/g==
X-Received: by 2002:a05:6122:4b14:b0:5f0:4bd9:7f20 with SMTP id
 71dfb90a1353d-5f1f4a42d2dmr825493e0c.0.1797952404949; Tue, 22 Dec 2026
 07:13:24 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261022105943.4003353-1-vimal.agrawal@sophos.com>
 <CALkUMdSvyg9eOUfsZPy-uvtwdednnavtX3k8BU4mbxYzkr5NhA@mail.gmail.com> <axFXbG7KVUxbTHP8@strlen.de>
In-Reply-To: <axFXbG7KVUxbTHP8@strlen.de>
From: Vimal Agrawal <avimalin@gmail.com>
Date: Tue, 22 Dec 2026 20:43:12 +0530
X-Gm-Features: Aa3M54r9fze8x0VEroYyUm-HBf9woi97D94-knc0tNAlb5Ch_tYc5UbpiKYccrM
Message-ID: <CALkUMdSAUBxsSyueDmLo+P58aJhWG2Xo3kpmLSW57zDuo5WjMA@mail.gmail.com>
Subject: Re: [PATCH nf] netfilter: nf_nat: do not link a conntrack twice into nat_bysource
To: Florian Westphal <fw@strlen.de>
Cc: netfilter-devel@vger.kernel.org, pablo@netfilter.org, phil@nwl.cc, 
	coreteam@netfilter.org, netdev@vger.kernel.org, 
	Anirudh Gupta <anirudh.gupta@sophos.com>, Vimal Agrawal <vimal.agrawal@sophos.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Florian,

Just checking on this one. I don't see it in nf.git yet. Is it still
queued for the next pull request?

Happy to respin if you'd like any changes to the patch or the commit messag=
e.

Thanks,
Vimal

On Thu, Dec 3, 2026 at 5:20=E2=80=AFPM Florian Westphal <fw@strlen.de> wrot=
e:
>
> Vimal Agrawal <avimalin@gmail.com> wrote:
> > Can you please review this patch?
>
> Sorry for the late reply.  I've applied this to my local tree
> and will pass it upstream along with more unconfirmed race fixes.
