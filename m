Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670025;
	b=2FF3M7oJvtqbUU6HuH9l7YElun+IthsMI43SFgkjpDDw5nmTDZFymnDLPgRW1PvtiW5e
	 ad1DCba2xbaQQ9Gyfn/BncAdASYZ+cxjv+AV+3vPnMGukyLMKtqZhbSD1u5FUk6Bkuddd
	 QCkBn0LjOsS92NssCl9SG7oFR6lAa/MnjQr64Tyr6cZE76NdgtrKYJ/5Y0nMU7g6MZYlc
	 8hMx3OLaFOEXcQAboC0R0rE5Jmyms9TlwYkgtKkrtPwDFcm6pGBUfNQIs6+vdNxlGqI1G
	 JBcJHuCm5t/IGI8OOobKE/XC6iundEpPaTUPplHj+1CbFtgk2lpEMchdENKdLLtNmjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=nxq42UBGWKnmYtnYoLNFvp+3axsFtBm4sDCS7J6sfP0=;
	b=h4rwscbdzR3GP99uf6obXtCV2c+XU+tLNhRUgRV70axElJnWX+tmd6xJlXf+zl8EXbSb
	 u0ayd2IsHF0u2KKEgJfrVZKYkrG9XqHj6aODguoydkAPKDlk5CLWwv3s1M8tKGMeW343v
	 SnE4DeBJYIAkpmhXG6htCtHQH/v6URCOzXWz9jG7eu1Irj766NDVumVvM8vTDXFrzXPgO
	 B2VE9zMJWtTLYPnZ7uzE6ZR/63dKwDinEnXbFPUblcm4A1qqPUs5zqw+n5RiTDgP0GgdD
	 NmGfB3+h3Yq7obYldChBcZzH8nwaqoJJPa/i3sRIXyuBsKoR/6BkybwlLo2xB9bqi8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--eugenehlee.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AhQZk7Su;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D3D0606A334
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 19:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D3D0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--eugenehlee.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AhQZk7Su
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f17334f36fso35266175ad.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796670022; x=1797274822; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nxq42UBGWKnmYtnYoLNFvp+3axsFtBm4sDCS7J6sfP0=;
        b=AhQZk7SuqGQKRUpOJbGcE6gWxd7lpozcEZIukKl6AvOVr/868R5AsYQB1jbgyGnGFB
         +5/GMXrtafxbr3et1nsKW5cm0ah3ZnLIWJIluzxfkrf4ddgL8SOHxAjIbIrxp9q/LbbB
         O84AwETac+NKhwKtKf2Sz4vCeJAVJL+WQ8BN7ljYPnSbPteZZN2hW+LCdflZn5jfsUFr
         /+8CkU94FWWwXtu80auyWfbL44p0bCKL/ia/skCO6ddcuSjV/1HoiiacnFQmgd/YZdfr
         ExprCSbFqqIuUMf71Wha6iO+JrWiuO7RqNAeScdADRHYOXlFCfHtUWz0lPvrumTxbxRu
         u+2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670022; x=1797274822;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nxq42UBGWKnmYtnYoLNFvp+3axsFtBm4sDCS7J6sfP0=;
        b=cQONJm9TEMohqy/1rUE2MfhUsfQ+sZbff1JX7mIm2YHgBm1TgwSzy56POpU86xZW8K
         5KtKkrMx/2zGBpqXPo710g6m9/Q1vsWYIYwlza6xJy37JfDLZcczFABdZz2e/+A5i3TY
         SsVT8Wqt/UhRCExYakXWvlsp0Mg/ZzKOxPDYByKgJv8kVK3qkkDfRAlRWG1rYuioJBt6
         VGs8AqYjda06apL5fG71m10Qry5NRLRnQS2hlLF+cvRO7R55kx9mnDiPPOWiWlohM6h+
         hCnx5l4uc5IwkRoM1ZwYtbkpAooEwPd0Np9AUdYBs6AlU5biJHPUXgApfArZHr52XZf3
         0DxA==
X-Gm-Message-State: AB4q+uHj9T4uqFYBv/jhZSRXgB7Xn/gztTcrEMIl6Zvw+U3GiqHeqUFk
	eWRKmL9vNLwBMTky0XHZ1QfeCp/dO9HzXvxh7u6THpMg5aghk70g0e96eUmeiWaLXzqd+GP8kwK
	NAWLjhjnWyGaMZBMNgJmueg==
X-Received: from pjbgd10.prod.google.com ([2002:a17:90b:fca:b0:3b7:e483:45a7])
 (user=eugenehlee job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2d4e:b0:3ab:5832:72af with SMTP id 98e67ed59e1d1-3b5e0622a67mr9061675a91.32.1796670022399;
 Mon, 07 Dec 2026 11:00:22 -0800 (PST)
Date: Mon,  7 Dec 2026 19:00:18 +0000
In-Reply-To: <179641106575.3146.8858224123043442972@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <179641106575.3146.8858224123043442972@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207190018.1027426-1-eugenehlee@google.com>
Subject: Re: [PATCH net] gve: Move XPS configurations to preserve user settings
From: Eugene Lee <eugenehlee@google.com>
To: netdev-bot+sashiko@kernel.org, joshwash@google.com
Cc: netdev@vger.kernel.org, hramamurthy@google.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	jordanrhee@google.com, willemb@google.com, przemyslaw.kitszel@intel.com, 
	maolson@google.com, nktgrg@google.com, amaan.cheval@gmail.com, 
	awogbemila@google.com, csully@google.com, eugenehlee@google.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 4, 2026 at 11:04 AM, <netdev-bot+sashiko@kernel.org> wrote:
> > Store the CPU affinity mask assigned to each notify block in
> > gve_setup_notify_blocks() and reuse it when configuring XPS rather than
> > duplicating the CPU affinity calculation logic.
>
> [Severity: Medium]
> Is this only a de-duplication? The formula removed from
> gve_tx_add_to_block() does not look at the NUMA node:
> [...]
> Could the commit message mention this change in default TX steering?
> This patch is also tagged Cc: stable. Trees older than d991666b7b699a do
> not have gve_get_node_mask() or cur_cpu here, so would a backport need a
> different approach?

Yes, this is not just deduplication. Reusing block->affinity_mask
allowed default XPS and IRQ affinity to align. I will update the commit
message in v2. The older stable trees before d991666b7b69 would likely
need a separate backport.

> > + block->affinity_mask = cpumask_of(cur_cpu);
> > + irq_set_affinity_and_hint(block->irq, block->affinity_mask);
>
> [Severity: Medium]
> Can block->affinity_mask name an offline CPU here?
> When priv->numa_node is NUMA_NO_NODE, gve_get_node_mask() returns
> cpu_all_mask.

Yes, the affinity mask can name an offline CPU here since
gve_get_node_mask() returns cpu_all_mask. Will fix gve_get_node_mask()
to use cpu_online_mask instead in v2.

> > if (netif_running(priv->dev)) {
> > err = gve_adjust_config(priv, &tx_alloc_cfg, &rx_alloc_cfg);
> > - return err;
> > + if (err)
> > + return err;
>
> [Severity: Medium]
> What happens to the XPS mappings for newly added TX queues if
> gve_adjust_config() fails after gve_queues_start() has already committed
> the new config?
> [...]
> [Severity: Low]
> Does gve_alloc_notify_blocks() need to clear XPS for the queues it
> drops when it clamps the TX queue count?
> [...]
> Or would it be simpler to defer the offline XPS setup until the queues are
> actually started?

Yes, the new queues would stay unmapped on a partial failure. I will
move the gve_set_xps_mapping() call from gve_adjust_queues() to
gve_queues_start() and track the configured TX queue count in gve_priv
so resets don't overwrite existing mappings. This also defers offline
queue count changes until the queues actually start.

pw-bot: cr
