Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489041;
	b=tfKuTgb4xAlU+BMopCB+4a/i+ApKe4XO+3oy+v3qesmIwW9uL449vXAEI3cFk/Wa/zcz
	 qC73dbB3pG52ktPKh9RDtrA4JT00vQ5sA+wvRcOCNEG3op6QQk3CBqCei6Mfwveff4C3Q
	 tavlPV+ZcIi4FQ5ZYKyCWpT+28RQw+zAP06+nkxYPpOgUqJK1AUrdtUcHmsSAOUurvW4/
	 vj7pc38FX3+PWRx0jRAjUG1Y5XITFQ7o+iE77BQBHj1IJJBs7amhGrl53GiBD90CfHtCO
	 3viAqcSkmHR1CSxQCuQ0nIclI8XPYZ0NutPLwsX/BHFwaOra1YEK0xqir7H0vxbhESA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bCiZU6OzcnteRmGhjjXvR7WXGc/oAhvrFULg+MmTbx4=;
	b=fSyuv1v1rBDLpw+7ShICGzPfarFemz9zVK/yVGq/PREed3hVcYAs6L4GSqpO5xzIRtAX
	 tBqeq39sikeEa+sxGjgRxiNRj4b//qHkNn+vlxXjIGgSnTijd3m2m7Fl9yc6+XBlv9bis
	 mIKbrOY7CqXmGw9rnYWUG0PS/kQ5i9m7765RqPEv0ckW20DwoPcAnH7bUJcmH1njuvEEj
	 ZikVampF1n+byQovFIoIDrTjygSP3dfcNtrZ0i3GpEkAaZhUMlexlQu+vlEomDyOqRYvO
	 DiTkIYD2gNa8eab8f7Q4LLXwsIsmiPZRwxMDwIUfm2VhLobdCf9Vxw9ywN6dKZ6RkaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hhMwqiB6;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B48C606A32E
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 06:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B48C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hhMwqiB6
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3873d290514so61470eec.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 22:30:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489040; x=1798093840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bCiZU6OzcnteRmGhjjXvR7WXGc/oAhvrFULg+MmTbx4=;
        b=hhMwqiB6xjsUIBo4IIoJ8Yp7gSPGbcO8jab4VlZFxpa60t/Tb3xqeAKyUCB4dJprTI
         yA9BchIFNZVV4Fgz1D+zvXLjmCmZwvK7wLsteDKqfqAiYmrN2SOXJn67+qNBt/NqSJdi
         dSnHIYGUhFJjxu/5tmv1rhw1ZK2sJIPq3qs42+M/H80LvqxpRqFiOyeTWnONkZO1Y44b
         kc9kj2tI3XfEznNf3zZZfOGT3iKWA39Z7DbCdpm7plPZiqZnbDSCSr9TqF2UzilavQ4X
         SyqykFPa/sOl3aMJQ32bFZENcXi30Jl393eueRoMNp1qoH4hHlQ4Cr0aKtkokR8/kuW6
         nnqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489040; x=1798093840;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bCiZU6OzcnteRmGhjjXvR7WXGc/oAhvrFULg+MmTbx4=;
        b=bYHqZ1bbZ8tVHtKVoqbE7ga6B6fpv2zUGH0olJbd8M36NoDK4z6pHeDBbEgIawp7cu
         TD53wLKjlvL78xWo0IqrJvXgOYKZlzwUALrfiypV26vLvreywMzuj0fmRRxKdYZeeyza
         f9sQJ+b4IW1BbXjTmTGgJOqmDNYCfDlZ6VUkpJB6GCGraUIdvEA1ahCgiY317X4Ox11f
         PZcTBDZXac5ELGHH73Lxa9MBm8r6oHdEVmkxTYnddpTmzYMsw87mmi0B1CLbGrKvKes2
         rQzJsCfuAnsRJ+4dCaob1wchA8B35SvVMPXwPKUJiPlCrwsnqLRpZsDiNDFyE25fZOhf
         6s8w==
X-Forwarded-Encrypted: i=1; AL+hErFN9PPT/SDkYBN0ztQ5GeZjfUyeFDGmaGp/LS7AKvnJHI3vlzfAB7kxjQEt8O0jEROtpPtc/kE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtdMaiHT3xWKcMrpRztWFpUcyEZl5wbAsj0ZAn+tc57jERFtgu
	aUgtU5ttGPKoLP7rAuCqgFqpPYqanZgLTyIc8r8I7E4k1mrM+RpjYMdQ
X-Gm-Gg: AZFdTZcOosYtn8E1YZW5Zsrv4NKDtbmMjP4PCrvO55LfoXhE6ZXthZyFDa6O57fpY3b
	e7OlfiYRtbAdOqcHzUmmN9VR1swpDnt8oqFle5/fwQM+bAH+RvDQ2OHVsJhp4i+LVyfh4b0FzCA
	M1h5poE54QGuO4SqCodQtY2uAgpABhTqTc6nWli6yIVpOLWp1VlWdn7oajOve8HuxiJroX97SSo
	GdpuRlwk37sN8I/ItzSUa6nNTAw8jRMEohSdzD7JkKbf+UMyUsbWOLJO2UGfiQiuYEyx2/8x/c1
	XeqtKV2fawFUpR+WwGxbdeZdN0sL2SmbHzEVEEZadsLRdlRW3vf70i9X7BLggEIwgjo3o1077Fk
	qIIMu3EHaudX8JCPLg9Vi0CXfmfztuh/n+sLFUOUmGdp9qpSvk2kdWjbh2tX3Hc+2uvzf+fs/IC
	WmFdy5GpHIC1CCiVS3CWJ10WU5jXyCOknPoyd+ih+lJ99xrBxdiBcfJ9pUHc0AwrpX6oPTbU5qr
	ST1qqzT6SS9JZkbZHX222SNqZfxH07SLDumnO5RAywukSBfc6KCbfcbNSMctZq2K0HVEYmY9jQc
	iE6QNLDEcmHF8rS6DRLnK4X0DrpU69NkiqX4NLMphI+hXiIk6RSQUWQxKlO7o1dZkaxXEP0yraj
	f4FRJzv5rA6GPyqdWB7tgC4aWDIcFpTsTJaaMMURaEbLBK9NZ2qrbThOz
X-Received: by 2002:a05:7023:c9da:20b0:1b5:88a5:80a with SMTP id a92af1059eb24-1bc0b0ae648mr1030638c88.2.1797489039976;
        Wed, 16 Dec 2026 22:30:39 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm19806588eec.13.2026.12.16.22.30.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:30:39 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	Miika Komu <miika@iki.fi>,
	Kazunori Miyazawa <miyazawa@linux-ipv6.org>
Subject: Re: [PATCH ipsec] xfrm: refuse a transport state that does not match the packet family
Date: Thu, 17 Dec 2026 15:30:23 +0900
Message-ID: <20261217063024.109483-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <ayNSdVFI-oS50MVs@gondor.apana.org.au>
References: <ayNSdVFI-oS50MVs@gondor.apana.org.au>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 17, 2026 at 12:09 PM +0900, Herbert Xu wrote:
> So this is just a bug in PF_KEY, you should fix it there rather than
> polluting the common path.

PF_KEY is one of three ways in, and the other two need only xfrm_user.
XFRM_MSG_MIGRATE can move the tunnel template of a valid
[ESP tunnel IPv4][AH transport IPv4] policy to IPv6 endpoints, and
nothing checks the transport template that follows it. And a sub
policy with an IPv4-in-IPv6 tunnel template and a main policy with an
IPv4 transport template each pass validate_tmpl(), but are put into
one bundle for the same flow. I reproduced the problem through both
of these with PF_KEY not involved.

I'll send a v2 that fixes each of them where the templates come in:
parse_ipsecrequest(), xfrm_policy_migrate(), and for the sub policy
case a check in xfrm_tmpl_resolve() that only runs when a sub policy
and a main policy are combined. xfrm_bundle_create() stays as it is.

Thanks,
Sanghyun
