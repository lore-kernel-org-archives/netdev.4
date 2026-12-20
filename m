Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728976;
	b=vd+m/DyFDqbVOCPON1XrL1KvQbaLCPphkM1OMrEIG+FDfASTuzVR4IEtHwEXwkPKH5Zu
	 awXply7LfURDanxVEIPm+A3h2NhwvHeRDF0c+bwQgLsa6Lo6zLCMd/pS052nKekGY7dIc
	 vm9DVE7KMB5LGUhAMGu1d8kf5UWnoDt/Gr9bqeVxnwA9snL4T5XrGiN1brkY9S3wbzZB0
	 2IIkHFPhoMTC8GWsqtaW4KT/Kd/DGTI5ZchlvogJ6SH4uaVZlVxHQfrxN2XWCx1gBuwLC
	 Rc7SQZutMkQzEWiL4zRPDXbWxccjQN66vb5foywWuZNvl3wiliWOWVzGt3ruoHd8m7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:Message-ID:In-Reply-To:References:To:Cc:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=wD4HKV8Ex9QO9aG3qpTgm9DInygUWR6LuOTUzunE4Eo=;
	b=UA3DG8bc8oQjE/ZKXAscN7uVZMME+Fc2kv4DKA9k4NvLZiiXtDkguMmpg6zcar9vqxRm
	 4Q+qOxsIXT6D7Ca10ElkhVoQr8kz/nivzMFduuoB5oo7t9878F20vslgnTVWksp3Z9jAV
	 Rv0jiyfutpdqqyx6Vmx9vdk5R3nHY7mlaQ4fl0y16PYX4cqh4MBZqPCg2oOZSrrUYx8vr
	 MHvEZFUH43SLy8jOMbW9aPIVGXgjQ8UgBGcddhIPLQAjnr41dCjwH3eEJePK0V2YnmEEO
	 yh68xnu+9uHDvXl35QVPVIlZdvn7rvdMExhqBY5eAdNbK0zNsw+Z33QpA8cwPt8+pMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KaGUJSmr;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE91606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 01:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FE91606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KaGUJSmr
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38aa699ce1cso805787eec.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 17:09:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797728975; x=1798333775; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:subject:date:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wD4HKV8Ex9QO9aG3qpTgm9DInygUWR6LuOTUzunE4Eo=;
        b=KaGUJSmrB0XT/nwQ7kjZH7gaD1CArAftqYZlZBEdVDVCL+DWMdixueC43pJSCDumb2
         l67xZd9bksBcD+CsbRPC4YdkcNJD7sJ869D1I8idZu+XKxnvTvt9X1ZOkakcsJTNG7cm
         rHF7KEZ0EgqljBFStlIexOxVxcVUt2AZVLGeHlv3AOR+iYu5K5ZEydNtVsxqWlHDtlGv
         X1NKFN8WTqXyFZJ04HTmfEsOq8v6bCt6ONYlABz9+x1KQZZbijzf6fJHCtPH3iB6Uc8j
         wtgYu2U+HhK08aeX20/qJ+QsHXWgrgmBwOq0IuoNuw2c05WDg3C2ugbqyHpUOjEyJbyC
         yUNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797728975; x=1798333775;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wD4HKV8Ex9QO9aG3qpTgm9DInygUWR6LuOTUzunE4Eo=;
        b=T8/P3Ny4peqdW8baZkkpx2jq3kWwCobLSzHWsJFdbyBTRWMwLS3WCI/HnMggFt8VX2
         U7YSs1/8J4oCF+4Rz7tGBCbZq6WVkKtXq3lTxZLWT9GqrXW4e5ukyv52h5P1SfgwJEzo
         tt6M0cxMfHhqpPSQXS8dY9ma+li4Y5QvnPXh4/rV7YE9gm4TXFtL3MQDsU6eL4Q4QiPs
         lpjLeswWQaYvu5Uh4Ki0VLvtqqheSnP5OwGCqutp9H3WFLEu7a1dckhs7fVllZ4nZq0O
         1Vpq8j8Uueqq7wb7Yl/9ElfLikdsgCgU2ODxdM6c67AFPfrdwr1Od1wBnjoGpA41Ab9u
         F+xQ==
X-Forwarded-Encrypted: i=1; AL+hErG5CinuyV+1KlJm3xexRyXGIytHQ16yQg7ZQzsVuVgkXQSRmbxau4xAVxWWW9gZMieF1/KclvM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEA77aojQ7hmlxpQpjQ/NIup/LcxUQH9xjPmkSEJLiTMjWUQZM/
	xkotFa4M5J6vVM1kd8tc2fYQ3bkXyEs8SuD5Vuhjxi3i9Nyv+drjcfxM
X-Gm-Gg: AZFdTZfa8Oov848u2AXkDHb/jQ/L1UP61zQLr+GbWKCOWEf3Oi1JL7bu4a/P0fvatPJ
	vaWIqwEY2iRlyEEpimGYSGqXyf0QFqXw2qQLfvus1E0nHNZj19DZUcQZtzxyTNN6Fu/7Wquk6KS
	MYtHn4ePabeIP/ISYIuRvCA3HJlQHp3oerFIA+OTBUGjX1vNjlsTqglXFU90gqI4GXO8HHMuc+Y
	OGSzZ7S+vNq+c1nCoL7A9rhJw/vhWqXtVFXRwtGteUMISWUxDQysyX3cBAkIMBX7dmTSvIruYWl
	TqBn2En6KMCRdCeD33HQnFe8NOW/fkgyFX7aoIF0Fr2sk44lA2Xk4pBm/QasSLhYEMAvaFlUxZw
	R1yX+TzGZatSXKsHnIDo0Vui6z+YevW/0YLB5/5m7Ehk3AaBlxKaFUPcl5zNKvpRw3kL6xp99OH
	ZXVGXBcJGUoza0awJI8pKUCPdgU/DEPRsevWUK2FoGGsLiy9RdR/ZKjgBBY0oC1MuwG19cBJPYf
	19S0hc1P8qJMT00wiaxL65kpZzlbhchfKdh8ep2Mlay5R0fq46A30gGsPk8f26c1BzQKbddQY8K
	tkD5cns3rbEEP4Q+XsS1cllFUfFZ7vS0vaforZgw2k87yZSiUEkdHYOihaDhSbvQKEn7iiCxXtt
	zeXndkxVk7TU=
X-Received: by 2002:a05:7300:72c3:b0:38a:3d57:ac0 with SMTP id 5a478bee46e88-38a99c8bdbfmr4306051eec.0.1797728975188;
        Sat, 19 Dec 2026 17:09:35 -0800 (PST)
Received: from [172.21.0.2] (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm10518046eec.19.2026.12.19.17.09.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:09:34 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
Date: Sun, 20 Dec 2026 09:54:36 +0900
Subject: Re: [PATCH net v3 3/5] ip_tunnel: clear encapsulation metadata on
 decapsulation
Message-ID: <179772807673.90178.3343518896594131806@gmail.com>
In-Reply-To: <179752402947.3147.14305599023090182482@kernel.org>
References: =?utf-8?q?=3Cb48e3008f9aec8ecd6d645e1bba6ef3c106abb89=2E17972608?=
 =?utf-8?q?36=2Egit=2Ekyuwoncho18=40gmail=2Ecom=3E?=
 <179752402947.3147.14305599023090182482@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, dsahern@kernel.org, idosch@nvidia.com, willemb@google.com,
 horms@kernel.org, i.maximets@ovn.org, jbenc@redhat.com, ecree@solarflare.com,
 ecree.xilinx@gmail.com, jesse@kernel.org, julius@bairaktaris.de,
 andrew+netdev@lunn.ch, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, john.fastabend@gmail.com,
 sdf@fomichev.me, david.lebrun@uclouvain.be, alex.aring@gmail.com,
 nhudson@akamai.com, mtottenh@akamai.com, aglasgal@akamai.com,
 m.xhonneux@gmail.com, netdev@vger.kernel.org, bpf@vger.kernel.org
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

On Thu, 17 Dec 2026 16:13:49 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: High]
> Is the nested IPIP case from the commit message fully closed by this
> change?
[...]
> The xfrm tunnel-mode
> decap still seems to be left out.

Correct. With an IPcomp tunnel-mode state on the receiver, the nested
IPIP packet goes through xfrm_input() instead of ipip_rcv(), and with
patches 1-5 applied it still reaches prepare_frag() with the stale
record. v4 adds a patch that calls skb_clear_encap() in the decaps
block of xfrm_input(), which covers tunnel, BEET and IP-TFS mode.

> [Severity: High]
> This isn't a bug introduced by this patch, but the sink the commit message
> names is still unhardened at the end of the series.

This is left alone on purpose. The same check in ovs_fragment() was
proposed before, and the reviewers asked for the code that leaves the
stale record behind to be fixed instead:
https://lore.kernel.org/netdev/8842a086-aa7f-4d2a-936b-59dc35724d5c@ovn.org/
A negative-offset check would also miss stale positive offsets. This
series, together with add700666e13 and 210f0db78707 in net, clears the
record at every decapsulation path found so far.

pw-bot: cr
