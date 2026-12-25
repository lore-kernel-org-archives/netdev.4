Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798217980;
	b=1bIK9nID9nGEx0z0dUdTyVujxYkcMYjm7xgBx+qMTniqD6G94+tZ5SenAwrrIsIQctm1
	 Us+XStANbPbLTZJ0oJNlunA9Ibn9szTYcN6Ed7IeuF3Pzp3VF9FPc+5rzk30a2SDSqzVv
	 doINKTTLHAmI+HewNo67cKWrKMY8WOCWX2ov8PR+7II+8ANMbpJa/G1PeUXBv4DTJPBKm
	 T46GnEPp84Q5gLqvYF5z5nUBJDEFXjT0/wNbUW182p44zp8ZIfSdwXDIhXVhR+beAsJPi
	 k0ZSodFw1pEMrWXPCtlLuJuqHqsTtOW61GrRp7V70FGj8tTf7c8p90MN96lSop1Vpsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fpeobHVKdyouXIycvpeGWq8U0MWElM68ONAp7s2kpOo=;
	b=H5B2AXKkmGySrmAWsLVkPiC3evo9lF2+fELxkmsNNoA0TOr+azAoySEXKNPHMwYVlq1q
	 g8l/X7Tv5Mte+/5pYU/F1UnQRukr7x51vwsm9nA/MvWDOjpZcWiaIpKB6QUG+9O3ZWMGP
	 1HNnnit5aH9iVSYHeStyRw/rrv9nQq3tTt/BUDY3gg2HtLvx81HZUeCoE+2cT8eUEpF5O
	 KVef5WG7DB8c9Zq/e0Lc631eTK8B/ZWhJHV3LdP2UNeoNe0/AwaBCfvK0gkemToZ0/maA
	 iJCdqrfAFpSYYouqil6iPnk8P8COuQayYBMSOzmKG2zgv8y2dJr48+vp8n9cM24ikMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b="PwIX4JW/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB8E5606A31F
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 16:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB8E5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=PwIX4JW/
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so2244401a91.1
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 08:59:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798217979; cv=none;
        d=google.com; s=arc-20260327;
        b=FKYURns0JRvG1Xl3LTChdVgAcHSMBEym3Jq6U2+EZkPfXlH2UoLcmtkEAVOdcH6B9H
         H8295sVow2oO6O8DbIkucQGslh/u1/n4FmGSVNbFnHE+og/1q6C1nR65jcgi6ZYcovAQ
         U/GblCrlreECZmaK7IucO8PPF1BHBCadvPvOn3d30tLbWq4iWYm2Tq7BcipXyrQTEFC0
         2SY+bkTcCLTz3ZM2YlY8stXv895Iwfsry+dCnoTCtR/ZcZ4QfHxsnT0TyfdUQHgqF+SB
         hEu0Af8GXhfNZJFde2cARgKwMw0E6j/Neg2xnIjg99+aWTKSmZdWvrwOnHRyph8RJE0o
         4Www==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fpeobHVKdyouXIycvpeGWq8U0MWElM68ONAp7s2kpOo=;
        fh=kMvfbrAgAW4WVzPJvX6Ci9lDEuencrwhR/EwNvptRf4=;
        b=HzuCHKvfkeiNBdfjFIt8vTrAVvSPxl6YIR3w8N/Yqafl9/d/yhd4Q68m3GcwYOLxp1
         RezCbqlt+MPAeRWTORgV1i0Tn3LGoNBeshd4LpG6xXt1m7QrrjJAXllJ81cJ2VIPgvQE
         6yHwbXlmpFNR5xchlgP7S60kJmZ/X0O3kT7kA5lEY58YA/pY+VQuuZlDM23/aRgRsL8v
         D0xqUe746eNlb8GFMw0VWBlL343VvEBkoqZrBJGyNvpfFWTK1Su/Di6au07iBAYl85Xm
         LVr3zQypjK7wsfa5JS+2yK1gheRze+gVQlS3g8P+3/ZbyiXvWfEhBG72Aiuj+zHCNDlp
         QIMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798217979; x=1798822779; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fpeobHVKdyouXIycvpeGWq8U0MWElM68ONAp7s2kpOo=;
        b=PwIX4JW/2hCyS6aWbI93z3MGTe9Gd2xBc5zvVVdE1kNIXUE08Fh1XUPwyVALeqFX0U
         7hBZ9/5XXre32X3+H9FCk44RjyvxUURqWVCtWWUp0SMRPfO+LM++emmOuFG5XziMeCBl
         qdswWF4PZQb/t/5KMT1k92rgUC5VPeehi4SQM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798217979; x=1798822779;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fpeobHVKdyouXIycvpeGWq8U0MWElM68ONAp7s2kpOo=;
        b=xs9wHs50RCDAFoQQQ6WTryJAhE32P98UGUDABhwO4oem9Jv5ViKTDuuLCa1C7/9BVT
         VQ97z/sOAn0H3wd+s1vccfwBj4KuOuK5bO3/woyfwyOGXBL7WFlizfEImNaOaR9Nk/x/
         RgypGGZJSOqstAxH1jW9QA6HDgA3ZP9SI3C3SNZlQntkmOQ6++iY/seQJDWkJLuxzgIp
         KOdOsDXc5nsBh0ibVyhTz1wb/U/WBt2zASIAh+K44Y/552ihHf8TCbeNVRMHEJ3Fc9Fb
         +hZ9jXQW1OXOgJm5Q9U1Rr7wbUBJjx+qYwQWkHZQK8C10UrQINiawN3LM8NzQcfZja/L
         A7/Q==
X-Forwarded-Encrypted: i=1; AL+hErHCW75RPbtc4vssy1M80JwDdTd3u66B/d6bsQu8ocY98h72/gotqRrW5xLI9tkk4Upq17NVtnw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8rM5qlEH8nKTpI7pzEl9/nJ+Sizg/DgotXwNSM/1F8oT/XrK8
	li+0xSlQxjHs4Eva/TQXyHdjYaGR3Wf794UNqMQBY/Q4P/t6o303D+bSFeHEJVI9WRH6QHifJIq
	eIp2WO3b/iK7xL4zabjtFrg/8v1ODxjU5nKh1C0Gu
X-Gm-Gg: AZFdTZeYrMfXTyk6B+GZVRmEAl5CkOvxUVzsu37Msag2EyPUO40iy9fAh853FgjdFb3
	Vu5YHFT0eu38434hGHuHzOCEqzV9oVTvq4wKF5HJNqz9H/82TfCPQL0nw3W88HqZvciWOCPcD0x
	6R358eXpmPzi9q/i7H/X5STwx0EoV0bKI5FEC23W20SsfW/8IkWhErOoGOBqWHatlDcNOKAAOuv
	IdnEaRpkm9B4bow/cdIVDDQQu09qXiarxotjTcvLcFa3qTTmipQbF7IFZmW+wSNnqjp1ChmMfmk
	WFwJ4FH5B3jmfy2MoLquTIbhKP1k7hjk3kDbxuNoyKOAGMWz1nZQOZiInP92Gqx4oHP73YfA817
	Up5sTrF6kv/7DevtD+PdXl+6jgCHZwDXtydndd9CIe0ANx2VBhwMXpTbpWOf5j0t3uzqAfMO0gt
	UVwdA/Y4K0VAJ/V2wZcYWKoCYTvYqc+0c3tMeNMN80RaVFGrqqWVkEYzxfb5kd4qXStArWyEOz1
	nK3Vi2ysjGRJigeSQ5qMM6Lm85lfw==
X-Received: by 2002:a17:90b:442c:b0:3bb:96e5:4cc5 with SMTP id
 98e67ed59e1d1-3bbbb7d8c67mr10124346a91.45.1798217978844; Fri, 25 Dec 2026
 08:59:38 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221222319.9125-1-z2ad0nam@gmail.com> <20261224123309.28829-1-z2ad0nam@gmail.com>
 <CAM0EoM=zo34We9+hrcKSwxTj+qoAZzyEeVusTYyqjRZTbyOaww@mail.gmail.com>
In-Reply-To: <CAM0EoM=zo34We9+hrcKSwxTj+qoAZzyEeVusTYyqjRZTbyOaww@mail.gmail.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Fri, 25 Dec 2026 11:59:26 -0500
X-Gm-Features: Aa3M54qDgwW-qzGflQeYXXevwt4BNNV_Rjo5VTeclqSsQlWYRv7Uzr5T5FTQFkE
Message-ID: <CAM0EoM=hjDBu112tKbEi=6ZpTf6wusWjdn9Ns7PY304owEx9QA@mail.gmail.com>
Subject: Re: [PATCH net v3 0/3] net/sched, openvswitch: fix skb state after
 conntrack defragmentation
To: Sanghyun Park <z2ad0nam@gmail.com>
Cc: Jiri Pirko <jiri@resnulli.us>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Aaron Conole <aconole@ovn.org>, 
	Eelco Chaudron <echaudron@ovn.org>, Ilya Maximets <i.maximets@ovn.org>, netdev@vger.kernel.org, 
	dev@openvswitch.org, Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, 
	Paul Blakey <paulb@nvidia.com>, Yossi Kuperman <yossiku@nvidia.com>, 
	Zero Day Initiative <zdi-disclosures@trendmicro.com>, Aaron Conole <aconole@redhat.com>, 
	Eelco Chaudron <echaudro@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Thu, Dec 24, 2026 at 7:59=E2=80=AFAM Jamal Hadi Salim <jhs@mojatatu.com>=
 wrote:
>
> On Thu, Dec 24, 2026 at 7:33=E2=80=AFAM Sanghyun Park <z2ad0nam@gmail.com=
> wrote:
> >
> > Hi Jamal,
> >
> > Sashiko found two more problems in v3, and I could reproduce both.
> >
>
> Give me time to take a closer look at both. I will get back to you
> (hopefully today or tomorrow)
>
> cheers,
> jamal
> > 1/3: when act_ct queues the first fragment and the netfilter
> > PRE_ROUTING defrag hook completes the datagram, the skb keeps act_ct's
> > nf_skip_egress and skips the egress hook of the output device.
> > It could be fixed in inet_frag_reasm_prepare(), keeping the completing
> > skb's tc_at_ingress, nf_skip_egress and tc_depth across skb_morph()
> > for every user, or in act_ct, clearing them on the skb it hands to
> > defrag. Both work here. Which would you prefer?
> >

I prefer the inet_frag_reasm_prepare because it fixes it in a central
location; note the loop can happen in other places other than mirred
(eg netem), so fixing mirred may not cover all corner cases.
IOW, it is stronger and complete for all defrag users and preserves
the completing skb=E2=80=99s traversal state.
But i am worried it will widen the sashiko "attack surface"'; it will
most certainly grab attention of other reviewers since you are
changing core code ;->
Unfortunately, I don't see a way out of the core code owning some
policy that is aware of tc/netfilter traversal metadata.

> > 2/3: on ingress there is no check, so a first fragment from a tun
> > device can make mirred send the datagram out without an Ethernet
> > header. I'd save the length mirred would push (mac_len on ingress,
> > the network offset otherwise) and drop unless the reassembled skb has
> > a MAC header of that length, on both hooks, as the OVS patch does.
> > Does that sound ok?

Assuming you go for the inet_frag_reasm_prepare in 1/3 then the "both
hooks" approach sounds safest.
Caveat:  it is a stricter drop policy, I wouldnt worry about netem
because it doesnt touch the L2 headers.
You should check the ebpf side as well.

cheers,
jamal
