Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797264021;
	b=FkbGkdXlCJZDUaSEOPrprc4I+1AG3vHpCAmD0k2foBCKV6y/nLXmQOHLpASW9I1V5mKQ
	 g9yZ+Ipa2yKHESZx24LbnNVO2q5imKSbVEPN3HusImjsl9cwBsekbQKDbQDfrtKzzogNi
	 NqnTFvOBDMD8lHU7aJHTGRKEwejUAIxEat+aUwuAmHFXW3syK+rts/ZxXH94cileMUKAs
	 sBxLAdwNxPaBhsKKht+ee4BitbTpQX6W4B1SLOvn/aAhNktGICCO8+pJ8LRLanYCJB4E5
	 g53UgAtma6VOyH+xoJD3tstWP+oNEUsS2Lt4G+VlXimFDS6/67jOdJMQ0LHuLiJ5msw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=5Mlo+UB9HqXdMQXyham/jAFdrgddT75kz1mq9P2ZxVg=;
	b=vFFfS8+yDaZX+GQUrCKXE+Q4NysH8IRws4fFkjODi5sQMAiOsywSNbiTQVpQLINd3vh9
	 nuNRyKK+piVI4W8UM6FKHC4ayOmlIingmobV1xGUmUNi+gy4FLR//1DH2P1Bpq8JvtFce
	 uGiSYqBVK4jUdKdoGy/aC4umirmChdzx04k3H3UaaaezkiOY0O92COyb1UZWNHoRK7Dwf
	 W1h6kR144gXT/GOP6wyhlaceU3lM7Wep3U2TW9mQALtIq3D/+skV8070xRiMX5/2wp3f3
	 CRXvQRXCt0gDVenkuZs9YSdnJLy1H2f89kmnY/+d4k+0HsNw3ZkQZ0mAKDF+89rMTLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=phYrFRpQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7924606A32C
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7924606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=phYrFRpQ
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-679aeeddc6bso3241736d50.2
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 08:00:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797264020; cv=none;
        d=google.com; s=arc-20260327;
        b=i4aE2iSl4DNkvGw+FqTn0cODpTTypePsHycgkpnMtzdOFVxKPkbHo//sX22eMZGCL9
         9f7AluNdeO0/7mBkW5ijOGUxSOJ2FYPSU0wNp0V4e5ueDadXFHG/jwO4J73z+G4o4HAd
         HhygAxS1PQAzPR5X+3XG3Tv21syiqTKxzRoCGrD/N6HaUtNyIsPkJVjpN43f8cW6dNjx
         TofSwWypqqj0CJQSJ6wNAMa/OcQ6DRb5XYs3mDL1S427XJ5W9Tj+NmynKeQ3y1JEBJAS
         0Bu1c01NYu14utuJ1RBMWuUEQJT+MlhVXmyVJJLyxQNKpec4fu6w/htxkkI03XvR5ROx
         q3NQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5Mlo+UB9HqXdMQXyham/jAFdrgddT75kz1mq9P2ZxVg=;
        fh=OlZ6UHL11kwv7o1fD0KkGJpWXdCdd4SVEfAxCyUqyAs=;
        b=CQ5vxtzV6A8i5tbQqnjO9YKtxVnvBU3mW2gB0Mjzm1/Fm/Wjnj+Y8Ic2PKjYQABH7B
         BN9j2t5vYC7xt23R2RwjmHFDSg0hd4ce8ple6hzW54XbsfL5uN2MQOjy9/V92l6gM34P
         oNEdzyqw3fPaquGYIhqSLRKb481SJh2C90hkaNcfRuWfelMJ4DTfSU6MYnunbSaSsBAd
         AhsLKvIdXKM9XOpbK8oIAAvCSKRv6WoT3ohZrhJzJXAFazyASEivZpYOKjHvnN4wcd2K
         waxhE/C7E4YJ1WQBSxSGuJu6fRABahoNzgaL72LCm0LBNhA7GlIr2US/JXICD7g8uku0
         iBIg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797264020; x=1797868820; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5Mlo+UB9HqXdMQXyham/jAFdrgddT75kz1mq9P2ZxVg=;
        b=phYrFRpQY6cNyl7dcFdoYmx52t2YxhPpJ2tV2FI0jKk2bZZJezb0+EYHqWdgU05bXA
         ZFt19SQ7JwO4hCY0EoawJJgNPjfyH/8ynhk2vfnIQMX6huT2/Jx2YdjCZgLEmEChJuUu
         uJnQIt8224Qy9L7p44+oRkj23wu4vGnJuYxMQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264020; x=1797868820;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Mlo+UB9HqXdMQXyham/jAFdrgddT75kz1mq9P2ZxVg=;
        b=AFJqW/dfhbH6ueuYE7J/6cfP4JEfv8nQygxu6ZQdEaEkvt+vumJWj/SwRqmh9Qfwsp
         GDJ8G0YnWkmuUwn6sObygXGHxO0D74DIEdstpJnZRX59tjtLF3A9488tdPdC4x4G/IiQ
         ZbAZjUyYK61dVGqddNw8uOV+6+4ek/qEN5iBeQOj0EZFGrVgqOSv6cwXAmruGH94eteO
         fCFoskjAq6Lz7dM1MvPv7kybe6DtJ/Md78+elcUYOefKZNzgquxkmJZuBONZvORy5uf2
         jkBcdmWdAwAxplcAhuVxMqZjyBWlCsJoYIv6m/ru1E2b3roEi+C+ZpnjBNBZ/w3SzXUy
         X6tg==
X-Gm-Message-State: AB4q+uHUcWUZb5mm0AjS1aX9T+l8fqAhNazushWVTDAs1bPV62QTtudI
	+poqPViP6YBDlNMzizQqy+TU3FeBp1ULrCti6Cwv39TEGhLtV1dZLdqE7AQ0u2ZluU3B63Nc/22
	+ykuOvMkjSGzpH0FnecGxOC+XX+OkidzouqUeYPRR
X-Gm-Gg: AZFdTZdPNivFeleKSAArO1rdhBu+eYit7j68tm+MqX2/z1ZiDN2M9nm9olUsau2gehO
	EAkSf3C3b12VHgFk6BPCquVYsiTP96dUgzQ5QuJQkbZLfGXQtKAkF/Oz1a17pX4sC1aZdD/0DtQ
	62Wici3RCJb6eGgCifjNJugRd9V96vxcHp/fQB+ZWTu+1A+v89b1TA3JbACx/R7QSOu1zO25ntP
	UgRzPpk3gVQIK9/sgqWuip+A0aHhRm35OeejmDIVb+w+Y60QRkjJQO4pU8p0BF/2EOaY16eMoHi
	jcOat7Y3pkbfDAV3u27hzTPsIBSR09VNAn5lm4WK2b7kbtXcLurwJ2JN9MNg0sCWrAosUtESG6W
	NWT2nMIl54GU+Y0DaZpGk7FFqJXvF5wq7nXuyBBDHKc3PF9TCTLrLj4cBJwgvhp3n3faOc+w2R6
	BLr5DuXtoYYHxKXiH5J+w=
X-Received: by 2002:a05:690e:4105:b0:67a:8627:afb5 with SMTP id
 956f58d0204a3-68067e08934mr2731036d50.62.1797264019392; Mon, 14 Dec 2026
 08:00:19 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <QDISC-TIAE.v3.r0.20261109173518@mojatatu.com> <QDISC-TIAE.v3.r0.20261109173518-2@mojatatu.com>
 <CAL4Wiir0Gev+Uh6+S9oMkKnb6Keq=84PZWj81zTEySbv0zqOvQ@mail.gmail.com>
In-Reply-To: <CAL4Wiir0Gev+Uh6+S9oMkKnb6Keq=84PZWj81zTEySbv0zqOvQ@mail.gmail.com>
From: Victor Nogueira <victor@mojatatu.com>
Date: Mon, 14 Dec 2026 13:00:08 -0300
X-Gm-Features: Aa3M54pmFF3inJ8X5RYXZBdUrv69ylr4KxmfrF1Mh3fnfpUrTSyJVqGFe6kBdPw
Message-ID: <CA+NMeC80PF_-Usd0tsm0_=B+N5fe+YYQ3VNed6K3yubiVvJ2QQ@mail.gmail.com>
Subject: Re: [PATCH net-next v3 2/3] net/sched: fq, fq_codel, fq_pie: skip
 empty rounds in the deficit-refill dequeue loop
To: Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, Jiri Pirko <jiri@resnulli.us>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Jamal Hadi Salim <jhs@mojatatu.com>, 
	sashiko-bot <sashiko-bot@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 10, 2026 at 3:26=E2=80=AFPM Eric Dumazet <edumazet@kernel.org> =
wrote:
>
> Le mar. 10 nov. 2026 =C3=A0 15:30, Victor Nogueira <victor@mojatatu.com> =
a =C3=A9crit :
> >
> > The issue: fq, fq_codel and fq_pie refill the head flow one quantum per
> > iteration until it has credit. With a size table that inflates the pack=
et
> > length to 1 MiB and a quantum of 256 that is ~4096 iterations per packe=
t,
> > so a dequeue over N flows can spin N * 4096 times under the qdisc lock
> > with BH disabled.
>
> I am quite worried by the complexity this series adds to six dequeue path=
s,
> for a problem that needs a pretty unusual size table to show up.
>
> I do not think the round tracking (first/scanned) is needed.
>
> As long as no flow can be served, a round gives one quantum to every flow
> and leaves the list in the same order. So the number of rounds needed
> before the first flow can be served can be computed from the current head=
,
> at any time, and added to all flows in one pass. There is no need to know
> where the round started, nor to fix up 'first' in the throttle, drop and
> detach paths.
>
> Empty flows do not need to be removed in the bulk pass either: give them
> the credit they would have had when detached, and let the normal path
> detach them on their next visit. For fq_codel, this also keeps the reset
> of the CoDel vars done by codel_dequeue(), which was one of the v2 issues=
.
>
> To bound the cost of the scans, a dequeue-local refill counter is enough:
> scan after a few refills, then allow the next scan only after as many
> refills as flows scanned. The scan stops at the first flow with credit,
> so normal setups only look at a couple of flows.
>
> Something like the following for fq. It adds a helper and a few lines
> where the head flow is refilled, and does not touch the other paths.
> All flows share the same quantum, so the scan needs a single divide,
> plus one per empty flow about to be detached.
>
> With a setup close to yours (8192 flows, stab overhead 1MB, quantum 256,
> fq under tbf), the longest fq_dequeue() goes from 8.4 ms to 19 us, and
> the total time spent in fq_dequeue() during the drain goes from 138 ms
> to 3.4 ms. The dequeue order captured with tcpdump on four mixed loads
> is the same before and after.
>
> The same helper shape should work for fq_codel, fq_pie, drr and sfq.
> For DRR, a class whose child returns NULL from peek() can simply abort
> the scan, as the main loop already handles that case.
>
> ETS has at most 16 bands, I would leave it alone.
>
> Also please, one patch per qdisc.

Hi Eric,

Sorry for the delay and thank you for the review.
I just sent a new version of this series applying your suggestions.

cheers,
Victor
