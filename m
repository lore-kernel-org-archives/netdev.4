Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796256213;
	b=R3RsHhjZ5IeuADSWyLcFfv0UnmqnfG7Zq7dGRyh9IfGml8EDusVfUrl70mbMTT0VlbGH
	 HX7nVUok31Pk5yZ+ubujTxqOLukJ4R8P+iWiWVDDtOZxgtWVHU+HYAW8vOuSzy1/rBPiM
	 T0iPQY/LChGIaiRlwTu2bewdtityX0QkNghCNxN/a/N0/dezCovLQCs3rSmzHCvHqqK4q
	 K+ovPZA8Ximk89YSsgySbaTb9MGvX04Z1ukpnQk5UMvJ386OCBAjU6HyN/zOtonjWIhX1
	 fx5hAwYUojPA+37Suvsb/NGrbNdqzbyv2uKgKk3o9z6KZIsqV2GMDPHPHWB6UhKdXyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256213;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=68+SmsYhUJRSSKK5JOGSWyWjxpP+w8M8bQDu3l5yieA=;
	b=QAX06eyrYJqXjtvK+zv3nzzp6DlWj11G4JAJoCEkX76HFCyVjmX2svW/eh/HGKsbUwiH
	 drFvXd2ycqr4lWIQdcn14m+C9iNDDGRiCz7mEr/YOy6VIz3fBJEK1NOAVaPlspAgcF82q
	 ZpF7L7jNUs+fHfoc3VjmYdvqN9UEFkS7gSVyOmKx7quEUmOfuh0LyzzyZcLqASfBvsQ9H
	 Qttjb+INxloGuWq2otzr4bcvhtvSkFKXkCD8xMC97nuKzuXS2hbtOqU33vDar72SvunWh
	 9/0rWI4JbC+0KWQGyI44E7v7mgQNwslWUyVQpHNp7AgyhZ7ETDROHCTI8HgUDJ4UutA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="Z2/tyy4X";
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12314606A338
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 00:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12314606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Z2/tyy4X
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2NpicV427450
	for <netdev@vger.kernel.org>; Wed, 2 Dec 2026 16:03:25 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=68+SmsYhUJR
	SSKK5JOGSWyWjxpP+w8M8bQDu3l5yieA=; b=Z2/tyy4Xx7AN+LMdKtL7YJ1bI2v
	iv0yj1RmsJqSb8Q9+tkk5iiPFWa34KimU3R50Ik5lvi7hE7qQZbSzKVLPt+5Vtgv
	JH2QA0o1fFV44x8NANI9LEb0y/AhIe4J82bB0sAdTA4nUX9UofTUDBrJ/32XkoUW
	y4A6KJay3le6bwoF/DXP1rKqjNj+E/LrzWY6oqTRpZwBCR7U873d9wBkYMNUjUHM
	ImcnLgjJkn0g0PvV61Bh/svz9Rr6fy8L5tJOGu9Rb0sniRNhtX3zc709sQ1wbBAE
	qU0vapSp65TJlHo1RcEvszTC/CoVv1zNh/Axx4WLKfSm7tmnu2OqQy2Ztdg==
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jawbv82j0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 16:03:25 -0800 (PST)
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48fcb657f32so8139232f8f.2
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 16:03:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796256203; cv=none;
        d=google.com; s=arc-20260327;
        b=Fr9bcUUupvoUNszNjhxOFV+5iV87/gTIWHpLnGKbXpvzkVIdREeKBbUXzmuoSmMt+F
         qWSifilafb9U8O74X9q7ORWfwp7B91o0zIOcitCLRLIeWXwSa6ZHmkiDu8s5SWWQ40rh
         3idfuSPoJE9SDvHPT1SsnGVRs3Utv+PtIeRmWYx6+B5dlRmwbA2zbF0S6gQdNi/8t55a
         5fuNX5uHI4Zy6b41gkYVQ19Yrm6FPqGI8YMcp/v8IuJ8EQ7v/bhf+z77/RqhgH/tDMzp
         JU1twE5O2OisbJmXM2NlkhJ8zEO/V3Ielwz2PUAhbqnY7RAsQtniLiB7YIw54O289Sv7
         Bq2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=68+SmsYhUJRSSKK5JOGSWyWjxpP+w8M8bQDu3l5yieA=;
        fh=0x/+WaaLas9d7uDB3MTp5wJuWIsnpwoXrRVouqVZ5MQ=;
        b=BVCqeo1I7Bizm8wt2PJwDSf5l46EMHG3ZChnynLJ1o5dmkfEdXlfavmwsEvRLti6a1
         14cK+ffSSwaxP3RBcE4pDmU3STu2p6wvQ4RXxnQvmd6LqzDyQRwpPg3ALL/S86F+ebfi
         9kAsPA4+FNf+BBZMJZwgAO+fYNccu9jDBB0I7SViuzUt0h4tOumhFO550me4j+3Px57J
         HC/P++LAdzZ7KOzq8zLyVuzG4hX6lge7CvbhKTWNccxfFSZjSNygFcX5kGSQfs2Vhl7x
         wG+BpcsF4VRxXAMOMwFPovRTpcuV9B2DUzCf7TI84RJNRQew377GEZf+wppvt4webDfz
         DCAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796256203; x=1796861003;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=68+SmsYhUJRSSKK5JOGSWyWjxpP+w8M8bQDu3l5yieA=;
        b=U6ji3PXY0hgDr+Vtvohhd8pytR1aphMi9T0UMxZvZnyH6qVitCZvvz+zqlgks5NEyW
         K4T8y398aePXxBd8jYen8+/zyFho7N37X5zhtXmmpkssccI3O9fACsrvgSDGVGlZMdNF
         J+co7MLVXm44S/IpuSMnFp365OuwH74qpXA4XWExShzN21Hu5MbxZQH6RW9OBeDfGGMa
         fuT5wV3M4OipSfN+3UbMu8coua/uouXZjdiW2abkdO3w+ykfHZDwgyp6JvG9MD6IfPs5
         Y8uaWsQPISaqy0gqXmKomKLVdiXOLXu2Z5IVUIL2suP82Ck1Y5tslgDb1tkzK1dFUIFQ
         rj9g==
X-Gm-Message-State: APuU4Z8w7QHm+q6DSNrQugd/1zWyAuSUobx+BxdwDlwnqcaOczeEFmVO
	B1V3vxkIGEKNGQl19TZJ9f4iJ/9qEgvFrt4dt9lMOWmkQsG8Nss2yPkZpIjW5TRtoDMjxLNExPh
	q8gIEOrDvsm3SEdD9XgAY8Jw1E49gUhP4xd+mP+7GUjkcnCHfmJTeIRTxvnT+HuHuFJARdaftw0
	6sMbjhHq51JuaBAIoR416alGc1R+gnNbk=
X-Gm-Gg: AZFdTZcdjgq99IvmvNxxXboHb4CeNqCgKC2LPTETZRb5yeog03yYaC/IlBHGw+fi3KQ
	yuLElssX8A4Fw4RNck3HgVlLTLCZSBM13b5TcmS/Ln2lfVPQ/LWyvDnfnhK+e79/vmB58TJLagb
	miRcoM/bmZbKzJ5eLXSGWAZ9mownfvgAsXtnLvRk10nV20J2NaCSVGXBpxm3tP+zbQmodVP87EE
	HsmtTmkgXQM84cgSnbNiqmt3gPNLN6t
X-Received: by 2002:a05:600c:1d0a:b0:4bb:840c:72f2 with SMTP id 5b1f17b1804b1-4bb889323a1mr809743435e9.25.1796256203587;
        Wed, 02 Dec 2026 16:03:23 -0800 (PST)
X-Received: by 2002:a05:600c:1d0a:b0:4bb:840c:72f2 with SMTP id
 5b1f17b1804b1-4bb889323a1mr809743375e9.25.1796256203305; Wed, 02 Dec 2026
 16:03:23 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-3-toddfreed@meta.com>
 <87h5h3irxp.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <87h5h3irxp.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Wed, 2 Dec 2026 16:03:10 -0800
X-Gm-Features: Aa3M54oYj7iVFfiuuHNSBlwNLmHRh-NNBUhtXWiafhykcccHIn_N_5X8s-wl1m4
Message-ID: <CADh2yMw2CgaPzcFcM4in5HHD0FPKWBP=gjPjGg4bu5AKrTUZow@mail.gmail.com>
Subject: Re: [PATCH net-next v3 02/12] psp: take the psp nexthdr from the
 packet on encap
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Boris Pismenny <borisp@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
        Daniel Zahka <daniel.zahka@gmail.com>,
        Donald Hunter <donald.hunter@gmail.com>,
        Dragos Tatulea <dtatulea@nvidia.com>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
        Leon Romanovsky <leon@kernel.org>, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, Mark Bloch <mbloch@nvidia.com>,
        Paolo Abeni <pabeni@redhat.com>,
        Pedro Tammela <pctammela@mojatatu.com>,
        Saeed Mahameed <saeedm@nvidia.com>, Simon Horman <horms@kernel.org>,
        Tariq Toukan <tariqt@nvidia.com>, Wei Wang <weiwan@google.com>,
        Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
        Kuniyuki Iwashima <kuniyu@google.com>, bpf@vger.kernel.org,
        =?UTF-8?B?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?= <ast@fiberby.net>,
        Qingfang Deng <qingfang.deng@linux.dev>,
        =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@redhat.com>,
        Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Matthieu Baerts <matttbe@kernel.org>, David Ahern <dsahern@kernel.org>,
        =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
        Hangbin Liu <hangbin.liu@linux.dev>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-GUID: tZjS8hHi_7kRJ0_uqNUblbkFECWgy0gZ
X-Proofpoint-ORIG-GUID: tZjS8hHi_7kRJ0_uqNUblbkFECWgy0gZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA5NCBTYWx0ZWRfX0ZWusW82mUHC
 Rd+yoUQ9O4fIJ8ueMO4bZUPFs2Hz+R68lDxerND5DRXsfBMjneyLm1sg33V7zIRpu5opCByQGnd
 xnWTPmDSfH8e80npRHNUPjdCw3+CbeU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA5NCBTYWx0ZWRfX6hxP2nBqHJTo
 2JTAYP4cYauxCiI/SZq1/t+9tpzg1cEHhvzq8z7aPzaGTvQM1v/6RiE+wxMJVLHZI/Y8zOn1Hy5
 +PrcB2OzHJwZrqB27lideAPtyP1K9wiK1hh5NlUvFcy6aDkiasZTKfcbx+Ltt73c5fwwFvKM0jP
 pvyTq5vQS2OfP0nffQRtPvw8kUjuxZ8YV21Cqrr5apMJSE7vPW84Z53yv4HyoiCneqWLPdnmGVp
 +iPo3hVtjYccJp63SS/KHyjh+2inv/r0g8RZf345Fjj9rpjST9fob1fQK08kp4TC6Db0SuDIIEB
 Sl2l7xD/w/yHwBJ5w6gDrOGNKbEZyq2e9bo1jHBWLX/WGCZqPVgnDTE2DbWzQbPlDiw2NZkmpeM
 A48E8aTUn9OtupqEPYGUM9LH2v+ZdouKQogzlc8u7yTC2fzo/W2fvSunsz2xzxGZaIIcOI8jvR0
 67b/yv7BLgJHts28Pkw==
X-Authority-Analysis: v=2.4 cv=Ao97T+9P c=1 sm=1 tr=0 ts=6b10b1cd cx=c_pps
 a=I6ewnrIBtnKHmb6SxpX7Vg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=PAz_-FQ8hEVmOPYdF0yf:22
 a=XEh3hdKRZFx7iLl6bzsA:9 a=QEXdDO2ut3YA:10 a=MqNruPmfsT8GavliLQMe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01

> Wdyt about adding a helper that does source port selection here?
> Then pass that sport to the psp_write_headers (unused argument btw). The
> block in the header writer is then just uh->source = sport.

Yeah, this is a good call. I will also clean up the unused sport argument to
psp_dev_encapsulate(). Coming in v4.

(still looking into the perf questions)

-Todd
