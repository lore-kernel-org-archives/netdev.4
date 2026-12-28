Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798493735;
	b=XrUolp0G6RJlXwPiB2joMkA2stmdFeZgJhUzjekg/KcU6f3r76DXl09ohZ19x84kdblb
	 BeY6zbqMcA8DKSmtL6i14DfizRViuM4Ef8A44NZpcQWjut2kMYiVLCeSLV8ZjBQ4K6fO8
	 FIlayUOr6zK2VPZCkZ9U/QoFCL3kX1u4bvoci7WClHqaIW04fEcLZLZcf1znP+rpQZ9Vf
	 TisuiX5znDm3gh8/W/EwV07eESI/+pGOnfsyXpfj16zP54x5jJ72ysEfSuKQUHlFEa8ry
	 PfJiECHrubBEoGOcmUVFx/abtKPFdQI+IFy/VFT0F0gqeyv386oY51fbKCLW6UQ8Avw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798493735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=AWIC+vhvkvTfT2j670yZQvCQoTiKv4wxULOTtELVj5c=;
	b=OTacoQTfue5MMgh1+Nhxi1mc8t+CfyKevXwJSxL8jy9bMZklnJga7Ygr/pcZEE6nKMUn
	 GcA/9/8IMQm+GxsCYXJI9PK1EQLW+ORdcYOd39hSuuV+y+js4Jh5TmJRjpyVZkDDO0+p8
	 /b0a/OgOQYGgew/5W+P/yodBkZgWvkfrv63w8CvuWypmndZC57xApTxqduFoJyNTHAJVy
	 bus3eAHH2m3sIceScx9m+VQdZKk/dzufr6TnL3yld5vqDbSTjkTMQUxAjyHLSzkRbn1hk
	 B7eq7Xe1y+wglLCOLFQXPnCCNP0YucEcVKdoYXTU5E3d+lL+lXn6UbBTLsV5cH6m5mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--eugenehlee.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kKJXLyMC;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA78606A335
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 21:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFA78606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--eugenehlee.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kKJXLyMC
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bbdf41fc50so5731318a91.3
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 13:35:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798493734; x=1799098534; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AWIC+vhvkvTfT2j670yZQvCQoTiKv4wxULOTtELVj5c=;
        b=kKJXLyMC4HlySrmg6G7mzQ12R93HpkXlLPltEEIiUtJAFfqgW1i0hP2PX5e1GslYhy
         93qUnqjmGC61zOrUdihibiinIZ8yb8YdEdpDVdYWjON3CB6gcVOCkzkckq43tqLjIQU4
         NyzEU1DAYb/qyH6yvITGgVJeeJiDizUI7+wPjiu64DTc9QQuojbCfUj+PjMCheEeKCv7
         7hD/tWcgE3zrp1lFYeMusyiSdvSv55Yc5oL0vmMTgKBsfXklvmes5PU4wM9BEbXk6rLI
         JABvDb2ggAkBQ9b9yyq1SyBLBrsqT6bTD4deC09SOC01a7ElodvOg/c4NSbDzBVyCnSr
         VRRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798493734; x=1799098534;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AWIC+vhvkvTfT2j670yZQvCQoTiKv4wxULOTtELVj5c=;
        b=QPIuBGbHO03FiSxG9GYtpR1zEbMNPLzUHa9hBsfwg22s/1jMYNXPi4ALaze7zkMZjB
         oNSLCvAkYx4P6HAZMTNz8wF0TleTqTGgDih8C9oDTUN8ouk5gFm30wy5f7RygJtXRw0O
         7uexoMeu5z+kbgXMDaiPR2dfE1Hfn7ASRs4ce6suYvvNO1MzTfojU9x0neLPiJpbc4wA
         bHXYikUIXyUfAWQ6EYMiqFpSkFWkAkwg5GHhoDcaBWY4oVxye7eAFyYeslAna9ukT6Ua
         dYAYJyt2WvD+aqrSl/WlJ1qTzhU9ax1J8BHdxTC4+2EXiTjurQ5B+ThamBxAfxraAMoc
         Tj5A==
X-Gm-Message-State: AB4q+uHBcCjwNHcUUzWWqQVhOzJhrVNkH9Tt3/O6Xr+v0g44ZSNE77Yf
	2Wl7VK0L98GkSgdPOxvXcd+qc0XAOfZHWpsr7moc41XP0Hm7+Efbc9YM9ThWwBCMQMBgrg7+RNh
	uXzdQjoBJljuEPTU2Wtb2dg==
X-Received: from pjbgd14.prod.google.com ([2002:a17:90b:fce:b0:3ba:9f60:465d])
 (user=eugenehlee job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1c09:b0:3ba:d4f:77e8 with SMTP id 98e67ed59e1d1-3bbbbbcc91dmr17712712a91.67.1798493733933;
 Mon, 28 Dec 2026 13:35:33 -0800 (PST)
Date: Mon, 28 Dec 2026 21:24:19 +0000
In-Reply-To: <179841796616.179043.9278933439432256707@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <179841796616.179043.9278933439432256707@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261228212420.4131798-1-eugenehlee@google.com>
Subject: Re: [PATCH net v2 2/2] gve: Move XPS configurations to preserve user settings
From: Eugene Lee <eugenehlee@google.com>
To: netdev-bot+sashiko@kernel.org, joshwash@google.com
Cc: netdev@vger.kernel.org, hramamurthy@google.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	jordanrhee@google.com, willemb@google.com, przemyslaw.kitszel@intel.com, 
	maolson@google.com, amaan.cheval@gmail.com, nktgrg@google.com, 
	horms@kernel.org, jeroendb@google.com, awogbemila@google.com, 
	csully@google.com, eugenehlee@google.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 27, 2026 at 4:32 PM, <netdev-bot+sashiko@kernel.org> wrote:
> [Severity: Medium]
> Can the default XPS maps and the vector affinities diverge after CPU hotplug?
> [...]
> Before this patch, gve_tx_add_to_block() rewrote the defaults on every queue
> setup. Could the driver track which entries are still driver defaults and
> refresh those when the vector affinities are reprogrammed?

Yes, the default XPS maps and IRQ affinities can diverge after CPU
hotplug followed by a reset or queue count increase.

For resets, the kernel does not seem to provide a way for drivers to
read or detect whether an XPS mapping was changed by the user.
Reapplying default XPS mappings on reset would overwrite user-configured
XPS settings, which defeats the purpose of this fix, so we only set
default XPS once per queue like other drivers (i40e, ice, ixgbe).

Reprogramming IRQ affinities on queue start for ethtool -L would have
the same problem since IRQ affinities can also be configured by the
user.
