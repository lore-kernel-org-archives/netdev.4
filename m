Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798483311;
	b=XZmbJNykF07TcrVgox/FqaZLX31lRYgi6WYQsgeCKkUrRKFdGtLKzYrGOryljwlGP1bR
	 zz2ITWAxmrD0k1UZoZuAGK4Ca6KC9HO8Zeu4ME0jGucg2NlMx7XtShYLWvOkWQ5xpkqbs
	 /OAY6cqA5oDPro5u4YNkMhpsujGq1bO5zkF26Fwl+x2Rnp/kjd00ie1CTcFgmkBZ72CtT
	 qtIm2Psm0U1NlgElXJFNc8ywP24j7+5ABHEGxJuqX5pDeJXhYTYcoZEjav3rxu2l4N+I+
	 wamqBIrH9rtv/RUKOdopK52VR54avikY54AtSdpXZaaaxFTxdLS2emkQ6fZCp2ptj+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798483311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZmIN24LqJLOvrqYIAYyiUZ6XhuwOB/0Vn5bBEKxw7wY=;
	b=AVrDv0FpzriarCJNcRH/CpqZ7IRRDrNOZWSJ6Tp6/wfSSkuQWYw9RRUiATJAM1qoKNDm
	 tGj5DogtvrjveLcDgQPo1p7c17ozcg6JOwieAf02/TdecQ95nmZTEd57jguT4RGu7Ivaq
	 0/VzypHPL95WH4WCQNVsL7N1ByrS+3BaZvfqXha6QohM2A2J3yutS7nC0ycWSvfhP1IcT
	 XrBWNOC2IvIn6UAOVzfIHDduIWOyrun8GwPtDprnYYEU3lN6Vbel4rbYqtXjNacDvnIgu
	 az8gqSJrkMQilMnv3XmUATG/XzRHzqbsnTutFf4N1ICnnwz8QlFu+0WzlAUPYtnAwvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b="u+Q/Uo9M";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D7FC606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 18:41:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D7FC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=u+Q/Uo9M
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b90f99dfb4so51092597b3.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 10:41:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798483309; cv=none;
        d=google.com; s=arc-20260327;
        b=dlO4MgsYRp4wQpE/k4gvbxVNqPmDh6L72QfkLozYP0KgJhBvZn6iFGFiKE/gG1My4C
         gy9ywYF3nzmDzYZLFIKNdjaMvIWN6GMeZsATfFX1DMQsa7uUigmeVxinUPY76HA1OsVD
         6OJtxUkC3AW9jhvVv9KaUmzrdA4i3Eh7SF8+QaxOEbKPR3WW5OvzyET4bbC4C9mlVRDo
         ZL6uI5ndSS0Z1pGRAw9aiVuRWRuWbrqPgSKeniYu60pQJCQr5JMVIGwV7ylswGRnP+Vt
         k+Wqyyac8tHZI3eAfFslANHDdR2MO8Qpj2IguxmDqs04YFmqwRCJCTL6Ma4wnPYuh3bt
         A25g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZmIN24LqJLOvrqYIAYyiUZ6XhuwOB/0Vn5bBEKxw7wY=;
        fh=gJdik1Xz+axuzda/ynTuNwjxyBzyk3Fu7OZN2cOkB+s=;
        b=sGG+h/DRIhvskiW/iyir3ce39Xs3ZU4922KwJILd6NizwqMqysXERFWBqyeuIkFZzA
         HvH6Q3g6IvWXKKn0MT5VWbwO45Sh72BBFG1VO2Tn7CxPSqiQFljZh7kx+cGR6ar3Xq7p
         Pgbd6g3rRB2RRzOgrqDMDunE7nfeNV7VEDdr2iYZO8uGkwN+wnZxzQBuvOX1kQpEPeII
         uyHA4KIlF5469n02qrS8y6qOet5GQQl0bVIZToGdyEroaKZpxpP0LElvTF9tsoSlvHLK
         IwrKxv4YJDBTdASiaX6kxpc3a9kmRc9t5qfO1oIdeVjLj8HSfLgCsDTEfnHwR+asXC7c
         IIPg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798483309; x=1799088109; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZmIN24LqJLOvrqYIAYyiUZ6XhuwOB/0Vn5bBEKxw7wY=;
        b=u+Q/Uo9MWVUyHPsiMmkCUgnGukLecHAXCFeCSNdhKLltg/oT5yfO2aWmhl9beugxL+
         vZatF2Jtb+6aCTCY8yGcloFNqKY0kQmZVcyIhso8zjDS90EzNQ2NWIShilo3DdgPhYAW
         ICnYYn557GfvPFxdMUv8LNWxcuVLbp/n5CD0E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798483309; x=1799088109;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZmIN24LqJLOvrqYIAYyiUZ6XhuwOB/0Vn5bBEKxw7wY=;
        b=r+jBzYvXzr8NJp623/S7sXdVnCKulaD7onFgZzaiF/9ejsagZzyiXbY/pmAr0/b+C+
         XfdTYY4Wyn+cB91eByHr32vqAF/M/mXJprjKyz9skOrd8rQZv6B7hdgRwtJXr/TsO+Rv
         YAbIcXzi56NZiaFelfTWo+cb+7j2Ry2a3ODlVsf9sHfBCKyC4sHgmc4oqICL1Jab5/wZ
         BrmBHzoF/tvAiP2sjpngm1hSrCuK4cxl4t2qFRRz47RvweM/sX39vnOhSHevmx4dMi1p
         qrByEnL2aeUcQViwaiRStpfrrGRQsiigqQH5ltEdJxaM3Uj/GopXZVtJo5WQWeFIVM06
         U/yw==
X-Forwarded-Encrypted: i=1; AL+hErH+W9xVJrAG76ATUq+v1fhg1VOW+SXDnwId4pkzIm5Enon0bnec1DdBUF8twG4c5RyiQ/ncP2w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmBfeV7sBkFOgQfqHwDY4ii/9NG8aI0m/Rq+2hnb6eb77iktvo
	jSopIuBrIXdxf9TiWzbvkpEW6CB4jhxI13EXEPq40Gh29+uLvXU8Onq27Plt+v+ubOL9vR3G0+r
	PMUcRl+HLPUaVewZ/mXNU/uQFEJjHrndgTdiDmgCd
X-Gm-Gg: AZFdTZed1yHcEGzvH4R1cFl39TLYKb0Zh3PuNWhrdJ7NP/b7NDwKwTyaDNELvZLyR+p
	4/APBLWEiztgxlI9yzXWXORyG5noHkDi5q7cJ89odwpRP3qCNVfpnRsFKIwkrtagTnNHBQPodpK
	6bukCjQQhIeZQnSjYAAgfLqBWHQge2k2cGYVemhM/bnGLklHzjf8i3+vuDXcm5FgTiIgfHHU5Gh
	q0I3QC3011I89cXvUxhlpYk0D6LSnh0nujUjKoTC0LokVVgUVF9S5b1RLfP9Y+IeuK6MFEvF3a6
	qGk4/JZsBr2GUiAjjYwHUCB5MhTwQqbZB78Bj8AdxINywFNLHrSacF33v6AlQCmEoBrrUr50NDO
	c8vZy41GzGi3VjV3WeLBxBpnZk+xKAoaPRq44pgLGSyTeWRJ4jpYAzhvyPE6mp+Us+N0gxqRK
X-Received: by 2002:a05:690e:b82:b0:682:126c:5d65 with SMTP id
 956f58d0204a3-682126c6681mr4816529d50.126.1798483309444; Mon, 28 Dec 2026
 10:41:49 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228113014.252835-1-omermetekaya0@gmail.com>
In-Reply-To: <20261228113014.252835-1-omermetekaya0@gmail.com>
From: Victor Nogueira <victor@mojatatu.com>
Date: Mon, 28 Dec 2026 15:41:38 -0300
X-Gm-Features: Aa3M54qzVCalyJgPGUZYZiZ2HMq_9pb_V1ZRSPDqwKFkKt0b1EoKeK73WDXsgz0
Message-ID: <CA+NMeC_Rg4kpB2cyjHAJ9-DXCYA=qSVAVkKSE92XFrnNhZ=iyg@mail.gmail.com>
Subject: Re: [PATCH net v3 1/2] net/sched: pie: serialize the reset with the timer
To: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Mythili Prabhu <mysuryan@cisco.com>, Vijay Subramanian <vijaynsu@cisco.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 8:30=E2=80=AFAM =C3=96mer Mete Kaya <omermetekaya0@=
gmail.com> wrote:
>
> pie_reset() can run without the root lock when the qdisc is destroyed,
> while the adaptation timer is only stopped later in pie_destroy(). The
> timer can run during the reset and, for example, divide by avg_dq_rate
> while it is being cleared.
>
> Checking the refcount is not enough, as a child of a destroyed parent is
> reset while its refcount is still 1. Protect the variables with a private
> lock instead.
>
> Read the backlog with READ_ONCE(), as qdisc_reset() clears it outside of
> the new lock.
>
> Fixes: d4b36210c2e6 ("net: pkt_sched: PIE AQM scheme")
> Suggested-by: Victor Nogueira <victor@mojatatu.com>
> Signed-off-by: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

Reviewed-by: Victor Nogueira <victor@mojatatu.com>
