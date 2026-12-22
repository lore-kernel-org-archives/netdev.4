Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966748;
	b=mBXgKFxsPmoAV4K5BcSVNziEgFKfHsdfTBONmiSVxmNLZ6/8rdjhISM/o/qCpipnc+FG
	 G5Ub/qJmJ9WCBCfO95iGcLY8gVHlQM6X/NhX3M9WnoWvq3zSqja/2Dj3B+OMQKBld4tfh
	 27uQ8jPY9qy2HZn5Xkz1ZEy0f+ZuZLXyRxx1MZBqb25xLMm4yFzoLlIhwE1JT1hbt+WWr
	 UrF2PhWw0FfdWSV3xD9OQunf3MC/OQbMtv3gIRQZ83cyg0arTF+/Xt2LxTpWwCz5RnzLi
	 eMWTJMPbgEHEdnCujJXNIN3NM/MXmkxUd3BG6UQbhQNFcZXPjoN1EsyKWDemDdvXkcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:Cc:Subject:
	 From:X-Mailer:References:In-Reply-To;
	bh=YZjtwyUXRr+CfyBhll+2nwFzkUSrVb/FBhDdCvN1sdA=;
	b=JRshMcyYYKRqnG6D8/20G9btHQAdSrap2gKIJ0YRiN0H0W5apimAa+POpWZIxuWoKhrH
	 mMo+Z99A+J+xOhmjy4gUxi2Z7M0zh4y8ovh58gcO6nVQkFm7rjWzLzw6ZnS9saV3YJQdt
	 /zpJrN2rndKN6kDXDOPFXHe9FmfH6yrhw0WaiHmeMsHSV81DVLbGezx2aZqEIOxb8VUm6
	 BrSFiWYa1e91Kes1Qv4hnNRHTz4M4PfHXHCMEaGuP8Qtwa2bGf5Nex4OqEH/xhAO/Zd/o
	 DwRIOGcT9sIf1dJJyuEAlA/SFMwbOstTtqSeTfZtmOezptUvXq7jdgcafa7eiX6GOUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WAGcbNLa;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABB65606A683
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 19:12:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABB65606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WAGcbNLa
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-9525216ba0bso174451185a.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 11:12:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966747; x=1798571547; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YZjtwyUXRr+CfyBhll+2nwFzkUSrVb/FBhDdCvN1sdA=;
        b=WAGcbNLa1k6ylHxVdxzdwnbOqvFB4dk9pDlfmrWdnU42hP3zTYFsYqzYup5C6hnz+q
         9jL/iTmDdupiG3Du/F3Y+OzP8moqSvTEeziUJ9zckIPgx6Mor1HNaYIOIZapOZIWiL/I
         TQDB736iynjCkhPDb9o/ev5nG9IwKtybXqYH4SjElBrVMYgK0UM900ACah8xc2uvxEdM
         nkRv/REsqnTh6iWLM9Z+bbztpSG37gTmie99Mdk6huzod9JCLsZnOTBOlAPZIEwf6QC/
         YKRSzNVD69eUI+DJujHmMeOqL2XXU2V0BNcInWDdRkwlyDyNhn7L4PqqEs0sBONZUnV9
         XwEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966747; x=1798571547;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YZjtwyUXRr+CfyBhll+2nwFzkUSrVb/FBhDdCvN1sdA=;
        b=BoFPQoMJV0LVMlsqXnL/v5YOci7Bi1CAlZHlRYrtEWQjDHyeQBKTuWVXsWNueTBkQ3
         mDhR263MySDqk09AOsVTE8yK0DIftVhREbbsQUA7MfZ3mJQXDnlMOLRGH7LiSnyEsscq
         5rfYMM5W57UA17C9utFweb3WIwJlZ78vOtYvzGNAGUEuKa+M3dVLPWOtHXVAmPuQD1t4
         3cN3Yvh6KF0seTwXB4TcfHqG1wLuQZO0oB0ejitGN/zx2TibJwqj4ojFGVMZ73fhsWbo
         rXVCeH4UNGbt5yTeMeCTpg0kJY4kMGhNIdhpG8hDxQHfXmYrwuJ7p7O8l3TAWkaOGSK5
         dgPg==
X-Gm-Message-State: AB4q+uFrKjgURGqCCYog3KIzayjJZ46c2pNTLv6zdQ7+hI4tPEiVRd6o
	Nzf2E9Dv3eK7nQFHSn3US8fA/9pdLjcruct2KmIxH9OeJZlNSNuhXmUh
X-Gm-Gg: AZFdTZdPKGMSjq30AbSZZFAPP+pe00vAx7ulmak09K+RksX2vpEBNAu0H3axAZ5Mu2I
	NSOekC0LuLXfyMym2NK+ZqPBQK6FFWjUHc9d4ZZdCcFKlCZYjSw1EATwenth21G9xtDrCLPT086
	CyHoXhXv7sXvpaFXXwrg4zwZ/M1XsT3YO24NUU9K3Ma7zHPCelrL/qJ5MawMgTg8Fct5q1XGXfg
	fEyZFtlkVXnznZNHqOBF9DHYdOCqB56QQiOGlrSufcNb5gd4SCkLp6cOYteC6MUytt/RbjrYIOl
	gt84N+eCd8CReYnhnwzf5+fo1g09q6Qbts9X3nA6Z3m8MHihRpBquMgGek+n411FWUJH8CMmpIB
	1CBskyrwPAZMSjXNAD2d9k1s392wdMcyHKcZ2C3hdLYU81krJgjVzUYHKBhhFnklJIjc0sYrPuQ
	pbmgpKl+E6AABEWHe8KSIuAeGfSmOKs48XX/nbFLGpy51gF4QOCPOZ69ULrj9QYWrxkts2OhpxE
	FXOfa4TwnndsLddBxzLtlhFb5WwbrkpvKWhuf2dvayrj0ub+1NGY1YoTf9g5zeHUBU4E+9IibaO
	X3hfmdmcHK9hr14alqrt3YFJMHjMLHNuHL2G
X-Received: by 2002:a05:620a:458b:b0:94a:ac6:8f1b with SMTP id af79cd13be357-9562b842c8fmr575939585a.16.1797966746438;
        Tue, 22 Dec 2026 11:12:26 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42d52bsm863667385a.19.2026.12.22.11.12.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 11:12:25 -0800 (PST)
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
Date: Tue, 22 Dec 2026 14:12:24 -0500
Message-Id: <DNRI0NTYO9MT.256ILKFTZZYOH@gmail.com>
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
Subject: Re: [PATCH iwl-next v2 04/14] idpf: psp: add psp offload
 initialization
From: "Daniel Zahka" <daniel.zahka@gmail.com>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-5-stani@google.com>
In-Reply-To: <20261216102331.1525250-5-stani@google.com>

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> Add the PSP offload initialization:
> - Introduce VIRTCHNL2_CAP_CRYPTO (bit 26 of the other capabilities)
>   and request it in VIRTCHNL2_OP_GET_CAPS if CONFIG_INET_PSP is
>   enabled.
> - Add struct idpf_adapter_psp to struct idpf_adapter.
> - Implement idpf_psp_init(), called from idpf_vc_core_init() on each
>   core init, including after a hard reset. PSP is enabled if
>   VIRTCHNL2_CAP_CRYPTO was granted, see idpf_is_psp_ena(). A failure
>   disables PSP instead of failing the core init.
> - Add the PSP device ops with idpf_psp_set_config(), and
>   idpf_psp_register()/idpf_psp_unregister(). The PSP device is
>   registered in a later patch, once all mandatory PSP device ops and the
>   datapath are implemented. idpf_psp_set_config() only returns 0: the CP
>   has no command to enable or disable the PSP RX processing, the HW
>   decrypts the PSP packets whatever the configuration, so the RX
>   datapath has to drop them while no PSP version is enabled.
> - Build idpf_psp.c only with CONFIG_INET_PSP, with static inline stubs
>   in idpf_psp.h otherwise.
>

nit: the bulleted list commit messages in this series seem atypical for
kernel commits.

> Signed-off-by: Stan Iliev <stani@google.com>

Reviewed-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/Makefile      |   2 +
>  drivers/net/ethernet/intel/idpf/idpf.h        |  15 +++
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    | 106 ++++++++++++++++++
>  drivers/net/ethernet/intel/idpf/idpf_psp.h    |  22 ++++
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    |  21 ++++
>  .../net/ethernet/intel/idpf/idpf_virtchnl.c   |   7 ++
>  include/linux/net/intel/virtchnl2.h           |   1 +
>  7 files changed, 174 insertions(+)
>  create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp.c
>  create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp.h
>  create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp_def.h
>
> diff --git a/drivers/net/ethernet/intel/idpf/Makefile b/drivers/net/ether=
net/intel/idpf/Makefile
> index 81b27a406747..3162ea913417 100644
> --- a/drivers/net/ethernet/intel/idpf/Makefile
> +++ b/drivers/net/ethernet/intel/idpf/Makefile
> @@ -21,5 +21,7 @@ idpf-$(CONFIG_IDPF_SINGLEQ)	+=3D idpf_singleq_txrx.o
>  idpf-$(CONFIG_PTP_1588_CLOCK)	+=3D idpf_ptp.o
>  idpf-$(CONFIG_PTP_1588_CLOCK)	+=3D idpf_virtchnl_ptp.o
> =20
> +idpf-$(CONFIG_INET_PSP)		+=3D idpf_psp.o
> +
>  idpf-y				+=3D xdp.o
>  idpf-y				+=3D xsk.o
> diff --git a/drivers/net/ethernet/intel/idpf/idpf.h b/drivers/net/etherne=
t/intel/idpf/idpf.h
> index 7978ca56d1d5..772b8696230d 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf.h
> +++ b/drivers/net/ethernet/intel/idpf/idpf.h
> @@ -28,6 +28,7 @@ struct idpf_rss_data;
>  #include <linux/net/intel/virtchnl2.h>
> =20
>  #include "idpf_txrx.h"
> +#include "idpf_psp_def.h"
> =20
>  #define GETMAXVAL(num_bits)		GENMASK((num_bits) - 1, 0)
> =20
> @@ -631,6 +632,7 @@ struct idpf_rdma_irq {
>   * @req_vec_chunks: Requested vector chunk data
>   * @mb_vector: Mailbox vector data
>   * @irq_mb_handler: Handler for hard interrupt for mailbox
> + * @psp: PSP offload state, see idpf_psp_init()
>   * @tx_timeout_count: Number of TX timeouts that have occurred
>   * @avail_queues: Device given queue limits
>   * @vports: Array to store vports created by the driver
> @@ -689,6 +691,7 @@ struct idpf_adapter {
>  	struct idpf_q_vector mb_vector;
>  	irqreturn_t (*irq_mb_handler)(int irq, void *data);
> =20
> +	struct idpf_adapter_psp psp;
>  	u32 tx_timeout_count;
>  	struct idpf_avail_queue_info avail_queues;
>  	struct idpf_vport **vports;
> @@ -767,6 +770,18 @@ static inline bool idpf_is_rdma_cap_ena(struct idpf_=
adapter *adapter)
>  	return idpf_is_cap_ena(adapter, IDPF_OTHER_CAPS, VIRTCHNL2_CAP_RDMA);
>  }
> =20
> +/**
> + * idpf_is_psp_ena - Determine if PSP offload is enabled
> + * @adapter: private data struct
> + *
> + * Return: true if PSP offload was negotiated in the last core init, see
> + * idpf_psp_init(), false otherwise
> + */
> +static inline bool idpf_is_psp_ena(const struct idpf_adapter *adapter)
> +{
> +	return IS_ENABLED(CONFIG_INET_PSP) && READ_ONCE(adapter->psp.enabled);

very optional: all callers of this are in files conditionally compiled
based on CONFIG_INET_PSP, so could maybe move to idpf_psp.h and remove
the first condition.

> +}
