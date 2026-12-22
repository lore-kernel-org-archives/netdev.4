Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974414;
	b=4OKr85Lvm80RC7cUbI7iB1yusRENEkLfKyX2KXHEO2vnxKTfhJ4KaD0yFcSh61gsy6TX
	 sjjp+2OII2cBdgvtTNOmjpd6yBW5AhHg+2NRNK0uM/5ltaeNNBRybGV2mNLdzqzPgarQZ
	 HQ7FlTRDeaSAAsYRmcK2zsyeEUE0W+JWEVGl0cc3Lx561yMiH84GUJeksd6CAG9lDdDea
	 nmDJBByp1BdQIpRwrcoo5lw7JwKfogaCirRPkURLtyG5K5bK5VK6cV0rH82eYYb1PoM64
	 8Om1CdmuHE7iarM2nbJMy+tWOATsCKp/i8zm9WREVYV80Rm0GKT3bkg3Ux3qgq4PGnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=5TfSHt9uI/qfy2xRX/gbJSSx4v462D2PPq3UjjsuCXM=;
	b=yxNkFYarxpjWedrFhRwGmKJFQO0oq77k4U0XnsHbPUMA5WUe4S5nBVmjUM1NoHw96reD
	 4fUG2fMGSsBb0ZSd6RhRzkVgK7ATfmpF29fjUMb8sgiziHNAaESo6BJGa98b9UQIDaam3
	 vtRZ3RuS/6dKlh7U5TdP1k+E8W3+qvXyfNquY1a1+sOJe57Oe61e8nnd6G1bKCVbtIhWd
	 cTlLagY5OxHosu82wf8Ts7++BmrtVlXNjXflmIqklI5JnXcgc/uI8xZHumcWceo5RQtAF
	 mFdewEsw4ezKzMVRSWeqA9QuQ4h+XkbmAeTAfoyk4Iz8TE1MpLhRcZ27jAlPVj+J/zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LzmSJvi7;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20EE3606A333
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 21:20:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20EE3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LzmSJvi7
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-952863b7614so163156285a.2
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 13:20:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797974413; x=1798579213; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5TfSHt9uI/qfy2xRX/gbJSSx4v462D2PPq3UjjsuCXM=;
        b=LzmSJvi7J+F0fievIvgboZ2dfRbrCjQAIf5o034oUo7eHZDbpq5OcXXgd4hVMe+SEX
         LR8kmM13D87T5wP9fDPblHJgyUtkt03Dv+OOQWiUKW0asLbIzxm1+hYJKXpjgTOOdGPk
         smYsuxBmQaPPUch+l0fHh/sCSHpmMGFsdwGMZ6CunNjedaHK0hyxkIKOUVz3Kdwu0UKl
         XlRSOWj8/4olIuasswllaA1RUjnQ5cO7T2RDcq2NQ3JYme+6WcaPIUp8jG7Fj2XeYkYh
         5DZ2kpesKCedf3RxD+nfXLfoLz8GmAn3lW5/P0WWLMiOj/aY9bEiVDa/54Cxs6njkODF
         cIow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974413; x=1798579213;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5TfSHt9uI/qfy2xRX/gbJSSx4v462D2PPq3UjjsuCXM=;
        b=zjcVailGJR6r2zGLGhwFboNj2LYDBkxLrQF5fFjTbKtYbYeGt5RxRDH2pLVh1MKnOZ
         +YLrGHtENE2ZfyN8spAuY1rYKxgjYnM91dWEurFhJkbtNXyUlw3fjI+fLBNi3jz0qzZv
         Rsrd09kNfs6Xq0NsCsMrv6+CX88MwmtVFitOT6w5gIr1JJLcL2v92Zk4sIiHbsFOXXlY
         ewX+yPewOybkcvfaClbPfq/ER2n+qKTU2sIua7FVU2hH9+tAxPtKE2SmAOeuCAivgJ8k
         yjPI8q+WF2RXXtf+3YRx1qkGHLjSKU1gsRVGBSpdHnnqFGdRFCRYXWpS6QJwKcWDSuQG
         YiMA==
X-Gm-Message-State: AB4q+uHpSBAC7E2vC3loct0oJjfmUYdw9JpdUUp9SJ+lpaf75YLzp3ql
	4byWjI19Kx25rUToSzLAn8hw69I5WnYuvf3AwHR3kQ0uUAv3L5pp21mR
X-Gm-Gg: AZFdTZfQCtS/bNiBubF3wZYyEM0fRM6Ct9B0Zoj9OfeLAOwF9plulr2h+yC1hA/GUi0
	M4knLRHKTqoykCL+Uv616T551FEx0YVi1U3iGnHXFYMglU9pyc2HmZLyjjTMFxzeXw/bTF90FM2
	rngB/phNkjHYXqVDGfYCe6EZBr/bt4RuT2uJls+veAx3h29J715sgv6R7FGetkb/vptCgeubTrH
	n5XKdYDDUzbwZpDEAn9ViT+ru7hb4k8qazfOwgnBm4Wt3jumd4UvNzD938i7ia4uXzZh0uUmuld
	s39+7Pgc0xdpIBePsy6t47MO7u3moHlGMTkuwiWDKMOvvfO9PZarKs5Jn67KLEoFV1yPiUC38+l
	zVMRMeeFv9aumRspnpZDZlUFE+AvMGr+GQFjVcxZOW3YZZo8MajODstzkp0dFsgiangX4bh5xjZ
	chGiOnHXS6hm/PtpbA9EqZwhs4HGZ2qj5gR5Pwi4gKJDemU5EDr4eSJbZ+jXKQlwEkNS7FOgRMM
	qu85E7FsjQQIaVYrdRradVroWyhVcVRyFw/mYm3x1uREwHyg9pUkZJ9U8vU4HaGP61GbzENaLVw
	qWuTsuisty1gPEAMAncrujo30xCrTbNGdDJ7
X-Received: by 2002:a05:620a:2941:b0:949:744e:12f2 with SMTP id af79cd13be357-9562b554898mr623042685a.22.1797974413030;
        Tue, 22 Dec 2026 13:20:13 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2206bsm89795906d6.22.2026.12.22.13.20.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 13:20:12 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 16:20:11 -0500
Message-Id: <DNRKQHWRCCRG.3RN5I07X6QU8F@gmail.com>
Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "David
 Decotigny" <decot@google.com>, "Madhu Chittim" <madhu.chittim@intel.com>,
 "Emil Tantilov" <emil.s.tantilov@intel.com>, "Sridhar Samudrala"
 <sridhar.samudrala@intel.com>, "Brian Vazquez" <brianvv@google.com>, "Li
 Li" <boolli@google.com>, "Alexander Lobakin"
 <aleksander.lobakin@intel.com>, "Daniel Zahka" <daniel.zahka@gmail.com>,
 "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, "Kees Cook"
 <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 <linux-hardening@vger.kernel.org>
Subject: Re: [PATCH iwl-next v2 10/14] idpf: psp: add psp tx key state
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Stan Iliev" <stani@google.com>, "Tony Nguyen"
 <anthony.l.nguyen@intel.com>, "Przemek Kitszel"
 <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Andrew Lunn" <andrew+netdev@lunn.ch>,
 <intel-wired-lan@lists.osuosl.org>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-11-stani@google.com>
In-Reply-To: <20261216102331.1525250-11-stani@google.com>

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> TX keys are inserted into the SADB asynchronously: the SA index of a
> key is only known when the CP replies. Add struct idpf_psp_tx_key, the
> reference counted state of a TX key, stored in the driver data of its
> PSP association in a later patch:
> - idpf_psp_tx_key_alloc(), idpf_psp_tx_key_get() and
>   idpf_psp_tx_key_put(). The TX path reads the SA index of the key
>   under RCU: the key is freed after an RCU grace period.
> - The SA index is IDPF_PSP_IDX_IN_PROG while the insertion is pending,
>   IDPF_PSP_IDX_ERROR if it failed and IDPF_PSP_IDX_DELETED once the key
>   was deleted, see idpf_psp_idx_valid().
> - idpf_psp_saidx_ok() checks the SA indexes returned by the CP against
>   the SA index width negotiated for the adapter.
>
> Signed-off-by: Stan Iliev <stani@google.com>

not hooked up to the driver API yet, and same for the rest of the
series. I will just ack as the FW IPC vs. the PSP driver API
implementation is of less interest to me.

Acked-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    | 51 +++++++++++++++++++
>  drivers/net/ethernet/intel/idpf/idpf_psp.h    | 31 +++++++++++
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    | 30 +++++++++++
>  3 files changed, 112 insertions(+)
