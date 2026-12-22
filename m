Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973422;
	b=AhvV6t0968JiNod4KeJjqEy85km7Gft/Qhb/2atUYOsD5pMXaLx6tDT1VEx1MD3S14dp
	 PvaQHvAGOF5HqMGOoyU3vEFMo1RJxBLJoJ8hDtMhFrY25mpXPOWt+/V9S2yiwZoMQ9KbE
	 wRNNWwBvIhV4qNOsXX3svMWUza+4VBbb38fjtH9PIO2d2U4yzGSP7L3aWkchytFts73+3
	 BfjBNeyZT9pdeKrf1rjr4dWmaIGg1lPYofgP9yIuuhcgRvwDa+wvIzvO8sjnOWoPVTJsN
	 CvBnPeLssl7tYO/ZiXQeAUF/ucTjy2QWTDN610d0/W5Hm5ij3CE8HI4RtFGNl8EANeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 To:Cc:X-Mailer:References:In-Reply-To;
	bh=26rENpPwmftPQqGlmR+hdupGlpxAFzX0jFWK4ZY6Y/c=;
	b=cvFf3gHS/cCTYrjq+Rbm6Qwb8OmNDx+hYgVPDJtsrPpsGL6whsv+mwcrewEyLceqE7cp
	 D2KXmIaq4y2VUX85y+6okiQOvQNHFxebrud+skGeZRAgBZjz6tijsZrlxl64uOnrN91t2
	 RWpeEgQRhaf24HzW9Zr4PrFQR+1+f2iqJ0gx9qjVrb/cHo9GJTu2Kc0Hs5jCYAP30ql8V
	 HOAqAuyK3RlUHCpDDszoRKT9k1VcLgNJZ4OFumy9tVH7CV+5SLir5OLeqtEswGCIRx1gG
	 CQfdCdLXqwfmh/6Tc/xqa9vFhH+IupkTIUlEeUqaNRCl/UEEERGRLtim2eoQznurGZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iH8VI2WP;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC741606A338
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 21:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC741606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iH8VI2WP
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55e717f7c9fso11515451cf.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 13:03:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797973421; x=1798578221; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=26rENpPwmftPQqGlmR+hdupGlpxAFzX0jFWK4ZY6Y/c=;
        b=iH8VI2WPTJr1N2he5T97Jqsex1pIfJYxIkvs/7lBQEs7/Cul2fAu7FhoBI6MURWeFy
         sUfldEP978Kz+OMf4oEolOrIfxSHbfT8mHQMKmEHyg+32yf/LwRAuZ8bSnRhMAXVxDgA
         Z5lhv8Do+yuwbgY01yiFsH01Tr5dyzUk28KjPcI3XeTWYzvn31Bjqu5hxw9Nx2Elas1Z
         3ch486XsU2t5aKWXmHDTZHIvK6APP48DsZ3GXxajlM5AzJYYaFLMUMVmXBIOV7RpxrxG
         +ieL46pshKljpNGRv3V1QDU7/8/ZnBmOaFjpEhS5c4PpZnAl4pCLk2vVNGIeYlCJ4DSj
         uMOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797973421; x=1798578221;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=26rENpPwmftPQqGlmR+hdupGlpxAFzX0jFWK4ZY6Y/c=;
        b=0xanegVOs0QSlr9WuiArsFBbFJT+PA5Kp78ceUSIyx2E8YnsduYAnjzdHuoJmm8wcn
         fiWQtQqP/xNpK35pa6Y2Fdfn0PrK3KxjRbxb3UFQb/FkzsrXVN5iGWZ8m/WRr3bg3BwY
         Sqkcra4Bulg5rvpgZmC5BBaQQwxFRozRKXHLl2RVQ32f1gJJ7EzIE/9i/Fcp8Zi+Lrts
         hdRHl0wBrUMU0KTLRDrYb91TSlAqpH/U7UiJWNwPZ5Wgh9SBK2XjmuiCMjuVxtdisKN+
         4CGCJOSjxoy7sorI6GN9HRG2Llc04JGkgwMojRtQRZa5/T+2HRG8aImiNtueeGZxxFLe
         TYzw==
X-Gm-Message-State: AB4q+uHgoQBn2ml88VVVQvefHkEv1iEO7xQG/+TLkim7AD5qfn8wK4iY
	eqzzCZqzleK8ItCa+ub/wLneaujNwYT+XXeqPzq9/gCUPK+xaL8tTBif
X-Gm-Gg: AZFdTZfcPeKqqWECPUrH8S89Bs6y0v2AO5/p7ETTNV6Op2AIwfAg/mbJSZ5V2bq76Lb
	B3zfouB8g7OtzKqaV5dP/daxCM47vf1mHqiOGVgQ1hu3AvnO3vH9wuglb3/5TYWMU6HNIPoLdRR
	UNCcd6BLQW8rtHpVPyWUqjvOB56EqKtjNTMtUSCGkwaRnCEgbbL28CW1nhlZ50/nAaxcEfHFKCb
	DbOIXQz/Ify7BkuvF8Kpx54ixmdgm8FHhaCSaQTKM17AfzBjC9ikzqcu4anAphZ1jI7nyBmn9KO
	cbAvoaDkaZZRPV5OAmM3ufaP97lnjvMSoDYeg2oW1X/amyO/2q8OqJSeNOgkkvk2bf8Zwdjfoge
	dzqtb7NDPRL56BcSAWD66h+Zn3bO4f9b2rrrQ7TZvuN8XM4WJ+msnk+1ncO16VNJU7d2wEAlxkY
	W39F7aC1/9wc1AiJr/yyDC/ZRrZSaoUEBrtRLAxpMBF8wltTUf871RXcNznjuuE8SD5AuVmWvMi
	7go8uDOSgb8BseXVC5eDD05hJ4oHzzZgrugYSNt8rnxC6KMV/ie+1aNZyMitLd82klZrGExJzzS
	nnilerX8Ryy0taOj4mrbwT8z5a7vAKRB3+6FYA==
X-Received: by 2002:a05:622a:506:b0:535:2283:20a3 with SMTP id d75a77b69052e-5608f4c3932mr66143871cf.33.1797973420693;
        Tue, 22 Dec 2026 13:03:40 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a4cfcdbsm100060011cf.2.2026.12.22.13.03.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 13:03:40 -0800 (PST)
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
Date: Tue, 22 Dec 2026 16:03:38 -0500
Message-Id: <DNRKDTO717TB.2VPZERWSJWF7M@gmail.com>
Subject: Re: [PATCH iwl-next v2 09/14] idpf: psp: add support for psp
 statistics
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Stan Iliev" <stani@google.com>, "Tony Nguyen"
 <anthony.l.nguyen@intel.com>, "Przemek Kitszel"
 <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Andrew Lunn" <andrew+netdev@lunn.ch>,
 <intel-wired-lan@lists.osuosl.org>
Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "David
 Decotigny" <decot@google.com>, "Madhu Chittim" <madhu.chittim@intel.com>,
 "Emil Tantilov" <emil.s.tantilov@intel.com>, "Sridhar Samudrala"
 <sridhar.samudrala@intel.com>, "Brian Vazquez" <brianvv@google.com>, "Li
 Li" <boolli@google.com>, "Alexander Lobakin"
 <aleksander.lobakin@intel.com>, "Daniel Zahka" <daniel.zahka@gmail.com>,
 "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, "Kees Cook"
 <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 <linux-hardening@vger.kernel.org>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-10-stani@google.com>
In-Reply-To: <20261216102331.1525250-10-stani@google.com>

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> Add support for the PSP device statistics:
> - Introduce VIRTCHNL2_OP_GET_PSP_STATS (566),
>   enum virtchnl2_psp_stats_type,
>   struct virtchnl2_psp_stats_request,
>   struct virtchnl2_psp_global_stats_response,
>   struct virtchnl2_psp_common_stats and
>   struct virtchnl2_psp_addon_stats.
> - Implement idpf_send_get_psp_stats(): only the requested stat groups
>   present in the reply are reported as supported.
> - Implement the get_stats PSP device op. The last statistics read are
>   kept in adapter->psp.stats and reported when they can't be read,
>   e.g. during a reset. They are cleared when PSP is negotiated again:
>   the next PSP device doesn't report the ones of the previous one. The
>   two stat groups are supported independently of each other. The CP
>   only reports device-wide counters: they cover the PSP packets of the
>   whole device, not only the ones of this function.
>
> Signed-off-by: Stan Iliev <stani@google.com>

Reviewed-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    | 58 ++++++++++++++
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    | 14 ++++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.c   | 52 +++++++++++++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.h   |  2 +
>  include/linux/net/intel/virtchnl2.h           | 75 +++++++++++++++++++
>  5 files changed, 201 insertions(+)
