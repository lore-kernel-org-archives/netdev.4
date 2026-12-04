Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796423692;
	b=5gddflLxr6HPwWalZ+pSOFDkupW/paa6WN8Cw2YUg+1dhWvUPEf9CUsGXvDU6MY7rpAJ
	 hdbBXvp+2dIcrMefJCV1FLl7moUa3vU6dvg7WSd/FkfJED9C/HCl1kbPr3oxxrWS0EzjP
	 7EPfZJfXawW9Ynef4uSfPQt7ad2q/zOZZhOZpYnptv0Nklq+fd4wbpZp+3kcAfm5Nz+aI
	 taYmetvwuAly+mD+vUhawH2qLUkXN/71fmHlkhzB9rN+UKiaoL6WMjQzwIdqdMkDe12Qk
	 5YEHv6gkjf3StEDSUetUcwR8pp+jZ2HVM/zsl/dbbalNIqkUZwnEI5EOzXeKjWCCFKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423692;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=PmC0EtbRjNCIf5nk3O9FMldE/7hxW2bzEN/McQKiHCk=;
	b=GOGhFq7BTFRDxLVBGc74pvPJmTfV5H0pDlEAXoqWH2OG85p4cKRAid1C9b4+S4pvx4Uf
	 EjUsalyVX4EbE00Ue88U1t3eC+y6ZunHLyBFla8U1yO9OkcDgZuPJiC6jtQhmnYrIxZwx
	 U0lzREdCAwITxH7goky3lMnjsUwmPIAqByBsyEYehJimSgRwkIPHP9I1iUS0lOak3dGnI
	 uLEuElBmkQW1TeA1JfUVWElMENtDxwplUSuTH0+S05jUPGVdBo/gsatcglU/euMbZQMRe
	 fNkIg3SvQpDBl1vDc7HEnZf+d3kM+qIz8FFBtKa4lamAMa+iibvsAjaC2Zoi9Uoy5EA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=WAAu9X0h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38E31606A334
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 22:34:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38E31606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=WAAu9X0h
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B4LejNi2552591
	for <netdev@vger.kernel.org>; Fri, 4 Dec 2026 14:34:51 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=PmC0EtbRjNCIf5nk3O9FMldE/7hxW2bzEN/Mc
	QKiHCk=; b=WAAu9X0h1SLmDDHBTwQgWnn6VLCHvTHR6XgTr4UtHwSRmPOeZYwBD
	cmOiBeIlWyXU5VsJyakVqjoWTzCi/c+/FEUTSl7uLIzmvxM6zReCAzkWUwE/q+15
	07qCZwMbnWNjByK/+6xRfGD8XoaGROo4oHoaDTFK+L18ICIbXxGoWScc71+xdzsW
	ChyK8YZYS1e3WMHYe2DmxbOHe1jHMzmXaHv3Tu8KnXGz2NgmQ/OydFbxOMUA1wi2
	sHyJQd1Woe0iCcPMZag9Mp/GG5qhcI7w8hjs9XUzgqGuqHhf6Rvyny1zpJDnQkau
	k/LPv58bdV2OI615TvUQL679W7Yy/+vPA==
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	by m0001303.ppops.net (PPS) with ESMTPS id 4jc3tpsc7r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 14:34:51 -0800 (PST)
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71be335b7b9so1553379eaf.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 14:34:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796423690; cv=none;
        d=google.com; s=arc-20260327;
        b=h4SjUfAdgToJFjm3s6Sj+kJniM4PlaP2i0neV9Jqq61ycNWNkXbXQ6jZMbBBhbfOKH
         LbZs7vs346tRdF4jCcbgDnTJcKl9YpM+GhLXv+7S6uYUPI/care3bOfKg6ZSJUaMh5ST
         nyT64mBhoGOZ0bkdB5jg+sxpDLcfkazIHY5NHNPGPOxwotiUN5WLMi+xplr6ZYlpO2Dj
         2E50dwVngItA6fXXBG7MxjkcuiNQejlxdTJWmDFedeDCbnP8ozhlkFto3sQBKWFgaogB
         fHZss7LuMDCa3RmDcC4UuTgAKhH7OzGfI+fECxhNPr9UbnnlGQYB3MQ0o9wcSPpRZK1I
         wiuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=PmC0EtbRjNCIf5nk3O9FMldE/7hxW2bzEN/McQKiHCk=;
        fh=6gwUUXiRI5bD+MSHcyqfoibXicv7XWl4N6on7ZTDw1I=;
        b=MqThwzyMIyZQnKLH40afEw+caR16HdOwCyn3VWM2s6ZwFSUo3mq6ZjwdjBpVFsse61
         l4PUXIZMPNYODzM3SmIg+ULimls5jZ6btCEjG97zP0N3eNOHM7ZqdZ/Xjy0qaIlXKP3C
         ZlkpbMuPEFxVL3DJSez08lN7NQ82XC5ihssEuTsuZgpWcKq9cKENb3s1USuOmYtpNxmh
         T9AQO+etR22LTeZcRo7isCQADA5qaaxGrMskL2SnLTRnCaiWUvwy4LhS7Zg6iiRAdhAz
         jyDvv2M8RNtq0zT+nrDbBkAFmiquA7HQx+Ak0W4+XWLgBgG70/1oU3ajA3mGQ+mW12So
         HA5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423690; x=1797028490;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PmC0EtbRjNCIf5nk3O9FMldE/7hxW2bzEN/McQKiHCk=;
        b=f5uQ31GJPu/WrXgLt/WtpACddOzhR65smKLxV3oXSa8npGJqS1l/VL1cA1Nv/lf6DI
         ss0TuN++FfWCRt5tEapMCGrfAvVQ8NqZPRyuvwf8oyUep9dFCtxjtWDMPeRgqTTcGM0/
         IpYkao6I4VulfWiZ0FJJPYgtf6kLbIEEk+Cj3btUYbQJ+6x/oK8IR91p4ZvRXzaUNf+p
         T8Q8hVOrjPYavVAr7R9fgluPwPHm0DCtvOhngJAm8Qc4JPf707ooino97S/ajrQ9Iqny
         O3G0RopJOTVLwHN2hlV9eQa77YlWqP/kIw6OeXx5xYU5yVxMDsXPSLMzXtXRKKa3PhYK
         k1jQ==
X-Forwarded-Encrypted: i=1; AL+hErHfBfaI7OKY0n57NR/QIJ8KSzT4xe2b2VVuLJNWRkE8nJbkYhP40BTT74d+fT7mlWaZH2EsUYU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CNClEDsMrPbcSJfb9fuin026rINttdhz5NNwjvQB69GbV3d9t
	6u1mcoEbisJpeZJuLoaZHTGh5WDPX12OVT/6Kl7ThD1f8urogNlOW53h2c2JnoWkAF97Gf4vpmn
	2JluJ+2iVSgddVu1T/MQAct9FP4bzmOgwRs75/xKShuqwMlIZzg3sH5ntY2P6LA2vTvFjg7hQ4D
	jDKaCMF6C1CdOv1UKL9WrAYfBcX9y0/lU=
X-Gm-Gg: AZFdTZfQxkN1XaY87rG03jbRihs8VYZf2SGfPuAnOztuEVULGTSMBQrhBcJww6YSsUr
	paLILrCXU16kOuYabosmJoeEdNnnqLz9v7PHdANkqsgxNFJx+nducvfBEZwxKHJrNXuNfmL8D+m
	ABs2bojTGBHpHB88zOP/KHnY65INe4L1ecXt1OL1YJZ9D1qNDFWCjNrrx4NdNAYAMoVX0RRIRr
X-Received: by 2002:a05:6820:a286:10b0:71b:1715:7cee with SMTP id 006d021491bc7-71bf208751dmr2472329eaf.35.1796423690381;
        Fri, 04 Dec 2026 14:34:50 -0800 (PST)
X-Received: by 2002:a05:6820:a286:10b0:71b:1715:7cee with SMTP id
 006d021491bc7-71bf208751dmr2472305eaf.35.1796423689907; Fri, 04 Dec 2026
 14:34:49 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204162723.755897-1-bjorn@kernel.org> <20261204162723.755897-10-bjorn@kernel.org>
In-Reply-To: <20261204162723.755897-10-bjorn@kernel.org>
From: Alexander Duyck <alexanderduyck@meta.com>
Date: Fri, 4 Dec 2026 14:34:39 -0800
X-Gm-Features: Aa3M54o6VJKQJP5HjuxSPdkdWaLAKIfPR9t0c7N3ScWmijNKpVaVVRie363XQNE
Message-ID: <CAOqJK24sBsJTVd2d+dkKnJM6UJcUhWCFLqoPcenxNGDa2No5EA@mail.gmail.com>
Subject: Re: [PATCH net-next v2 09/15] eth: fbnic: Receive into XDP-only
 memory providers
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Andrii Nakryiko <andrii@kernel.org>,
        Eduard Zingerman <eddyz87@gmail.com>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Nikolay Aleksandrov <razor@blackwall.org>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Ilias Apalodimas <ilias.apalodimas@linaro.org>,
        Magnus Karlsson <magnus.karlsson@intel.com>,
        Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
        Donald Hunter <donald.hunter@gmail.com>,
        Alexander Duyck <alexanderduyck@fb.com>,
        Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>,
        Mark Bloch <mbloch@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
        Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        netdev@vger.kernel.org, bpf@vger.kernel.org,
        Simon Horman <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>,
        Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
        Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Emil Tsalapatis <emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>, David Wei <dw@davidwei.uk>,
        Tao Cui <cuitao@kylinos.cn>, linux-kernel@vger.kernel.org,
        kernel-team@meta.com,
        "Mike Marciniszyn (Meta)" <mike.marciniszyn@gmail.com>,
        linux-rdma@vger.kernel.org, linux-kselftest@vger.kernel.org,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA4OSBTYWx0ZWRfX4D5FQ61w/4ec
 gkeov2mxHHppgDZK2DJIDv0LaV1WYsOgu2QHU3/4AvNijb5LMobBGHElVYuN/7jxkRdcW9lzrJ8
 JZt137dGSSqzFfFQ9al1bOwE0qGePuc=
X-Proofpoint-ORIG-GUID: yvKc0a1Irip0oREKq0ascStA3PbCZ4qC
X-Authority-Analysis: v=2.4 cv=Wu6+otfv c=1 sm=1 tr=0 ts=6b13400b cx=c_pps
 a=lVi5GcDxkcJcfCmEjVJoaw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_78whYxrdx1mplLwxq1U:22
 a=FOH2dFAWAAAA:8 a=HabI2mT8BcBX9wMcOLMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: yvKc0a1Irip0oREKq0ascStA3PbCZ4qC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA4OSBTYWx0ZWRfX1Sg21hiU+KvJ
 SWuECLSDWZTSYsymPJzUZ9RXTrBJ/s5PJlXFc/vCvSKQwpqeff9JnxEsQft36JogL/I7xxsmUdY
 sjMntTZB1Ntf8ZScBCrHkezgCBJWIltQOVzVcHkSJ6pHt6TzgvhVAwMH9KIFDtmpOGD7f9YvcfP
 xf05iDKFFm8bs4kAqePxZrqXk6OPTCrlKYDz1Zigmrf8QaPoKzIgjrJD9bUdq9QcMq/D5qOT8Sh
 v13/+zEwCUWmpAv6Ik44rQOun1/ZTgcy8bwci2BbnFhsafmyWdw5yS32kQcpOhw5Jv5MaI99glf
 xCR+EWssIMIJTLEtNawde7sp70B5OI5rayxgaAnBfJWUjhvBI6WqS9fbzwcYUi6K3rrfxB4BvKf
 27jVI3x7E4DY5yTDZEDl7TcrCicjvK3zKxA5a+S6YyxiKxVSr/h/5hkM9QEjyWLv7SXjT1aUUga
 ElfUIGkHFgtiz6Y3K6A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01

On Fri,  4 Dec 2026 17:27:14 +0100, Bj=C3=B6rn T=C3=B6pel wrote:
> fbnic still handles RX heads by page address, so an XDP-only provider
> cannot back its RX pool.

[...]

> +static bool fbnic_has_xdp_only_mp(struct net_device *netdev)
> +{
> +     unsigned int i;
> +
> +     for (i =3D 0; i < netdev->real_num_rx_queues; i++)
> +             if (netif_rxq_has_xdp_only_mp(netdev, i))
> +                     return true;
> +     return false;
> +}

Not a blocker: net/core/dev.c already has this loop as the static
dev_has_xdp_only_mp function. Exporting it next to the
netif_rxq_has_xdp_only_mp function would save drivers a copy.

The rest looks good to me. Heads go back by netmem through pkt->head.
The rings are filled and drained only while the NAPI is disabled, and
the FBNIC_INTR_SET write in the open and restart paths runs the NAPI
once after the queue starts, as PP_FLAG_ALLOW_XDP_ONLY_NETMEM asks.
The fbnic_pkt_tx function still finds the head with virt_to_page, which
is safe only because the core turns XDP_TX of XDP-only buffers into
XDP_DROP.

Reviewed-by: Alexander Duyck <alexanderduyck@fb.com>
