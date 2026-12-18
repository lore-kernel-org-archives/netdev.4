Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797567723;
	b=wyoCOy8Zg1arbeEvddqJCnL1noF5tx5mgIU44j6D72hBmFs5z57Kfw/pKOzrsiK+/MGk
	 7peW9mQjXIn4q/HtUKg6JQnPmpCMFwi+zSjaqbZfyxtGT9VPJHdxftc5ISDD6mJWQWjy8
	 XmeVwGmlZAd7GoEnyVwO7e4SlTOvQ+AAx+/0zWbRJRGuCJKCbOhXV8NFM+6r9wyWuHcNz
	 x3LfqZIneOFLUNXc/1EfTXb4kkgH3COhsF0f98qz39S3mzbhOsGEZquApjFhUwS4ohEkd
	 AlpHyzTnZapGIhYn6PxjsQAKXpk1jd74yiO3z0BJsQ1Uq1e1gKqjn+Uyz0vc0/+lGKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jayqU4+HBcyOTl1Rub6hHeDKfz9jH407mYIZM+4fx20=;
	b=pCGaBLPCDYwZKSVjdT+CBUlN4QXJlQQ9dYgsFrt2mnZ0GBjgQbauAbciKXeD/ciBHHV4
	 hZQ3Y9QXCagoHzG5Lyhu3A//W4llqKRUz7eY6aR+83cvFe4wAOlwJuSh49WIZyJhjqI1o
	 KEJpr1SAaacQIIjf8Gs4c+bVy4Cc4nFF8iZCyt6U59OHCaFNa9+VHXPU116/ktIe2IoW2
	 Jnsea5YEDv0gbOrhzYs4om23U1ytgzCtNlijnHjyUCGuwxSeRT0gWNeNWiPAxM7DgiYwt
	 wbyYCrbBXWKxWEFokBL2aWCbCKoIcmOvzoaSnc4bTuNnDakqJUUR/Q67sEBIpb0TY9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rCN+UYPn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.137
Received: from mail-yx2-f9.google.com (mail-yx2-f9.google.com [74.125.224.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C4C4606A31D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 04:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C4C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rCN+UYPn
Received: by mail-yx2-f9.google.com with SMTP id 00721157ae682-8b7caa9f752so4559217b3.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:22:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797567722; cv=none;
        d=google.com; s=arc-20260327;
        b=B2o1hkcbBSf52HXyjHvPt2a1Vl27lrifn+r3D78G2aMFPX1y25kuZNe0+37sYXMBDA
         exWuqHbm8+SdrrDGK83haMHb81qs7KdevY2KImhWybvmbd5/S6UHsVTok9tidY6jMFaw
         kUIJxA6htt7rD5UiLIYSrRBkiNeRrkMIEGf4MMw10JPvdU7wDZnq5+ci8T0NW0Y+K6dX
         uFwW5NfZRRBO5k/hBvakljivoshaTpfzM8DLi6qEHzUneP8Bw7MLz16cnizZksfyQOKk
         H9I3+KviXUJnnIcn/yZQOnrvkQOOS83k8R8vg7/+xhYbfr2Z2lyetqdh7vPy2gLeoj5u
         FxcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jayqU4+HBcyOTl1Rub6hHeDKfz9jH407mYIZM+4fx20=;
        fh=qM+45gLmecKBrccqmDMjNtXLH75Z7IQTtosXiX5yFmU=;
        b=FJU1ym9qY2dHeiDs9pqv5EAw7fQ2NMqpo/S8UgA2EPUB3lO+Plyl/fv6vIAWg9AUJz
         ewtEf0MEhzsv9WorEHWjAQu0shKVwaX5vxe7eBSzlQOpnfsK0yV/FHnsjQqQnGg4bmnr
         fTRE1d4qZRMICJwY85xEEwwapxqd3F3gBvsN/xjHkqXh/o1SjP5yTn/UYRGFlUswGw2G
         45krEghLzrAZhydqbuRCDdGJY3a4lqdSaTtxP95rGSVoY0pXg+3xRDNggJUahEwC3FHh
         Go4U2mVM3nPVLKo0Vt6uZ1s9F3Kn94PROT3I7ANUr8M/QeErSzh2Syf1yaJjsa/hWwW3
         Q5DA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797567722; x=1798172522; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jayqU4+HBcyOTl1Rub6hHeDKfz9jH407mYIZM+4fx20=;
        b=rCN+UYPn72JkaSFKemCxeQm1xNsksWLZd4OXwj7PXB/eoRqsOUe4NkUXmbHtopjXW4
         v4Z0IT9ceCl9mX4NPNnGc+XoUtoS8U/J/sNbxwKCJeacahTW4RNOyiWCAgbNPUZFMWAg
         vQwOOReM7Rlz7m5TBKmyWLrCxN10xrjsRBSbtp+iSOBQHVWBiNVxle7Z9qAdNtud7LQX
         5Vu74Q6u+4oSzFqfdIPFyaFC/gQng0pbpRRcC8hDf+zdMOYKKvZtz+cTz1CYxKdv0tpF
         Mq8GEIfVupG0l3xJpHgO82VazinZiXAGZlj5kz5HmAgJaBivI127RN6GcgHlWQMyiG50
         G5Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567722; x=1798172522;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jayqU4+HBcyOTl1Rub6hHeDKfz9jH407mYIZM+4fx20=;
        b=ZufrkQZ+CU55QJVLo/qjBi2h8hAJPr24v8mMbJhu04R7sD8oPlB1XqG7oFkQmNPjlF
         hUJkIWQF5UzgG3m+DwVP11IAf035njhgt/YQP4PcCKUc5UPJHnZ0DErl4gaO7rlH+adj
         Zvo2rUd62gze4dz4DpMF74RFj8j118NlHKMo0/0GMoDWpy7sQcw1qYDvi3NcSrTQCyQw
         Xtp3HFWpGtiiIqJNQEQDzLI3ZImldEYMjDUoOGAG+mk+uZpSqbifUnp7syie3ts7GvW2
         7N99jFEqk4sAAtyBRAuRtPH0h7Tf9zdkugUNdq6pEdtmiaz8eIjhxeC3ctWVD2Vtw+Fh
         lY0g==
X-Forwarded-Encrypted: i=1; AL+hErHSWx78vgNNA+bPLQsmFv3BS6HpMYPQBuWsRFPJNmlJgIXUfSJrDh9Z6zrPZq/KAJ3scNYjqeM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdYaR8GeDi8EefnLwgzKXgz7pDoGHrSAV6PwehkPdt/7c+ucbZ
	saCFrXjGcjAWVlJu0HAlUo6ae7zMcYAiz04cTYIqT8YBjvTVdiHuN+oBaykajOspbHK2ny5nw2G
	hZ+BQ4xS43+LenCx5pXjqNIh3Jt6YeP8=
X-Gm-Gg: AZFdTZfVRytWtzHwXqPaEuZOyy9GBsVxoQt1Wv9YLXlamVL/hrUNZWfchqTRatxL7Y+
	8gI6sFwONNclci/satwFusQmSx0+U9BjWkMFBaKauIfWe82WqOt+COIpGCae23mHaoFFscOWrik
	t9DO8hBL6dsAtv3D3kjigaIeBT7zjJ4cA6oRTu5r22KaSps/GEKtrBa3qaygALm/AvT08PRO8HA
	tXZqKJyiQfJ6ZsJAyw2E2u2jKluyZwhqnmJM81gd2e/MmuqitiYp1VAr/T0Vj8BdC1olvXhxzl+
	UdAZ260VLPuOtJYPGbyk5ZmFoG2cG2yoNcGuh9nEGqfWgisgOmuxhlhJIaWSCzOyV7SOIG8LkGc
	e3rMbMlaDg1WPkgkXu6KMjZdrkwHZksZTtMt5TW1Jg2eCzeXlGOZrRNLrMQn20IDTOZSuSKJ1U6
	7te3CoEAnu6koHMA==
X-Received: by 2002:a05:690c:60c1:b0:8b7:c80e:740b with SMTP id
 00721157ae682-8b7d8978a3bmr15465297b3.15.1797567721669; Thu, 17 Dec 2026
 20:22:01 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796818005.git.x24n8t@gmail.com> <8468be3cf8e303e39beda19b0f35e43aa40c8747.1796818005.git.x24n8t@gmail.com>
 <a2ff251b-292b-4517-8203-c934b4c7ce7f@redhat.com>
In-Reply-To: <a2ff251b-292b-4517-8203-c934b4c7ce7f@redhat.com>
From: NonMirror <x24n8t@gmail.com>
Date: Fri, 18 Dec 2026 04:21:50 +0000
X-Gm-Features: Aa3M54q_DIVL-_Cx2qU9Tores7JCbpqzW5QD4NhGOsELGkIODiLOAGCRwS7AVCw
Message-ID: <CAP9BBN-LnmhdNbCQewc014c0W9+idaZphNaY2D0QPwFLFrh6pw@mail.gmail.com>
Subject: Re: [PATCH net 1/1] ipv6: validate prefix lengths in rtm_to_fib6_config()
To: Paolo Abeni <pabeni@redhat.com>
Cc: Ren Wei <weir@nebusec.ai>, netdev@vger.kernel.org, dsahern@kernel.org, 
	idosch@nvidia.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	willemb@google.com, horms@kernel.org, vega@nebusec.ai
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Paolo Abeni <pabeni@redhat.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=8815=E6=97=
=A5=E5=91=A8=E4=BA=8C 08:48=E5=86=99=E9=81=93=EF=BC=9A
>
> On 12/11/26 04:46, Ren Wei wrote:
> > From: Zixuan Wang <x24n8t@gmail.com>
> >
> > rtm_to_fib6_config() computes plen as (rtm->rtm_dst_len + 7) >> 3 and
> > (rtm->rtm_src_len + 7) >> 3 before validating prefix lengths. Because
> > rtm_ipv6_policy does not cap RTA_DST or RTA_SRC, an attacker-controlled
> > prefix length > 128 causes nla_memcpy() into the 16-byte struct
> > in6_addr fields (fc_dst and fc_src) to copy up to 32 bytes, triggering
> > a stack out-of-bounds write into adjacent fields of struct fib6_config.
> > In particular, rtm_src_len > 128 overwrites from fc_src into fc_prefsrc
> > regardless of whether CONFIG_IPV6_SUBTREES is enabled.
> >
> > In addition, inet6_rtm_delroute() does not invoke
> > fib6_config_validate() at all. Reject rtm_dst_len > 128 and
> > rtm_src_len > 128 in rtm_to_fib6_config() before copying RTA_DST and
> > RTA_SRC. With this check in place, RTM_DELROUTE with a prefix length
> > over 128 returns -EINVAL early instead of -ESRCH, matching IPv4
> > rtm_to_fib_config().
>
> Please do not send reproducers directly to netdev.
> >
> > Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> > Cc: stable@vger.kernel.org
> > Reported-by: Vega <vega@nebusec.ai>
> > Signed-off-by: Zixuan Wang <x24n8t@gmail.com>
> > Signed-off-by: Ren Wei <weir@nebusec.ai>
> > ---
> >   net/ipv6/route.c | 10 ++++++++++
> >   1 file changed, 10 insertions(+)
> >
> > diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> > index 824f73ef4525..33c02519e77f 100644
> > --- a/net/ipv6/route.c
> > +++ b/net/ipv6/route.c
> > @@ -5233,6 +5233,16 @@ static int rtm_to_fib6_config(struct sk_buff *sk=
b, struct nlmsghdr *nlh,
> >               goto errout;
> >       }
> >
> > +     if (rtm->rtm_dst_len > 128) {
> > +             NL_SET_ERR_MSG(extack, "Invalid prefix length");
> > +             goto errout;
> > +     }
> > +
> > +     if (rtm->rtm_src_len > 128) {
> > +             NL_SET_ERR_MSG(extack, "Invalid source address length");
> > +             goto errout;
> > +     }
>
> Sashiko noted the above may cause regressions:
>
> https://netdev-ai.bots.linux.dev/sashiko/#/patchset/8468be3cf8e303e39beda=
19b0f35e43aa40c8747.1796818005.git.x24n8t%40gmail.com
>
> which would be bad for stable fixes, even more this late in the cycle.
> What about limiting the copy to the avail storage?
>

agreed. as Sashiko noted, RTM_DELROUTE previously ignored an
oversized rtm_src_len when no source subtree was involved (and
sizeof(cfg0>fc_src) fixes the stack out-of-bounds write without changing
any existing validation or RTM_DELROUTE behaviour. i will test and
send a v2 shortly. Thanks!

> /P
