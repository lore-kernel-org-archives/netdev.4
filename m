Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618470;
	b=oeohdhQtiEG2dtQRV6tG9lZhI2d6QsvWVFTmwltNClvw6w8PH7z254eg5wbPxU5NlXJJ
	 ZU1zTTYFG/Dr6KWhfq6hp8DIZttXt/BfM7/iSNjb5A4KUctw/oC9pshJ5k1+XOY+xa18a
	 5XlvlihB4LlVSW/b5Pgg/CGNEnfNJAkyRpdUyOGg9CV3ifJfzOBGdFAI7LVd+ZBzZgOtm
	 w7vwMpKytdnkAhP0c+GpJ4QUQIPce623TeWSb/8q+Rayq6NMiXhkQ20TpSyo7ZKmPYbqs
	 nmSre7hoIunzHH3SP9FWr3+c/lYTCxP5tIMlLCV4oVilZVtXeUi5702xiABZY/eRlAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=WDdsTxgKJGi23RQf9ZdsKF2ySbCxUufDBkGvEDUd2cE=;
	b=MoGG81J+Td0D5rWtgdH8hpNqE5xhVF7c3w3aLqSWLm65gpn69Dp2o+73V4rtnR7wK7jY
	 szrLeCEVYeY6KKalwWOixWy8dY38WOjmUH9WfinVxeqA1B23RPwcNY/aExHLWrp+I8tXV
	 R3pTeX+rqZjze1GZPIhQ2YBPOMENlI7wylc594ou93qgS8XJoD5ecEIlEdiRpSNkc4pDx
	 iJDNWijEmjMw36iUQ4UnG5dPsdIkMLb6dNRHDsy/C9YAltb/FEfHN/HD8TWtasC4Wxm6z
	 ogG6QUjqQWMAL0uWbUKLZC4Y555zFCoezscrkCQTLNbsBeXOqVDV9BkxuSN8R6EMRRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="iz/Mkjxm";
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E6E3606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:27:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E6E3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iz/Mkjxm
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd652c0385bso1644700a12.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:27:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797618469; x=1798223269; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WDdsTxgKJGi23RQf9ZdsKF2ySbCxUufDBkGvEDUd2cE=;
        b=iz/MkjxmylSfZxDfICFT7166lIUyAuFO4vLf65dGaNZtIx6MPmCPKDO1HtcGUQicaX
         vhWKHlu6TimpZgfbjuDq4pTMPrYyicsuYh0DetuZ352vhRVM6yL9VRn2CC6esG0eJo1/
         2ZDm7+lqUme8N6etok/Jem1FgFerQR+TE1Ov2EJCvOVQI++AbJbX/v/aKz3v+gMb2h2k
         cAxFc/VzXa5AKXpJ6s/6BQWKlRxQHuI96tQ1RSd5QSqOVghxL/NVmNEP74Cy0t4PGIC0
         r/jOnNmXnLx9xzkEzJtaRdYkqaNQdH71ey//Vz0U+UtKNbfz6huxA4Aawv0wfmSPbxiN
         et/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618469; x=1798223269;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WDdsTxgKJGi23RQf9ZdsKF2ySbCxUufDBkGvEDUd2cE=;
        b=PXbch+5l3QeQjwEDJZycLCtZ70+UgvNTp4UFIYJ6Go3hrL0cQxf+sA8F8inxeA6d3z
         cbgQXNy6eLq8DiyeTSTWxQlDsUXfTOAk7vxQm7CvA8Bxl0vGEgPNx0ZiNMgDf3sDCkUM
         1+Kub+TxJlSbz/KzoMMJVsIHigCT0QLt+EUHXLIKKnTV1ZIkiP/DRL/jaQ513u5daC6h
         +lMBpQYJgDAMVPWJVj2+cemhm/0k29Ln4D3+18yxJSZpHPRqcNJ3fxwu1VSqsletNMlt
         SBp8BBdpjqMTeLJSM/rrsWg5jdr3LEjo8XgOLK5+I0SLpxCdsIdigJydqUaCffcjYM1T
         +5Og==
X-Forwarded-Encrypted: i=1; AL+hErE0lOpYsB7qfdbyYuDpTqRVN0aUe5G44k3WOZaXQrL+3xrgN9ou6e3rUcbAYszEQa8mrZCJuYU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKHZyNF42Z8LM1uK3cd9NNrYYT0gcr9RgU2xhZ1yQTFZLarU0/
	z5XiH4GtTId5+29tSgNQSDt2eydH6fLr/zkE0/RaBheIXzN8fqpQ2UmuZTSaSjj9BS64VQEk1w2
	CdYdR7PEg8avJbhH3rtAx4wasJxd+8TiQgA==
X-Received: from pgfz19-n2.prod.google.com ([2002:a05:6a02:84d3:20b0:cd8:c321:70])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:8210:b0:3fa:cfec:227d with SMTP id adf61e73a8af0-429e89a81d3mr6197529637.57.1797618469121;
 Fri, 18 Dec 2026 10:27:49 -0800 (PST)
Date: Fri, 18 Dec 2026 18:27:48 +0000
In-Reply-To: <20261217-b4-pci-link-up-timeout-v2-2-4a120cfcc83f@amd.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217-b4-pci-link-up-timeout-v2-0-4a120cfcc83f@amd.com> <20261217-b4-pci-link-up-timeout-v2-2-4a120cfcc83f@amd.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218182748.2253381-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2 2/3] PCI: Allow quirks to extend the link-up wait after reset
From: Priyank Rathod <rathodpriyank@google.com>
To: Brett Creeley <brett.creeley@amd.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Yishai Hadas <yishaih@nvidia.com>, Shameer Kolothum <skolothumtho@nvidia.com>, 
	Kevin Tian <kevin.tian@intel.com>, Alex Williamson <alex@shazbot.org>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Lukas Wunner <lukas@wunner.de>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Eric Joyner <eric.joyner@amd.com>, 
	"Nikhil P. Rao" <nikhil.rao@amd.com>, netdev@vger.kernel.org, kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Brett,

A few things I noticed in patch 2/3:

1. Checking `active && !use_lt && pdev->link_up_delay` directly inside
   pcie_wait_for_link_status() also affects pcie_retrain_link(pdev, false)
   (for instance via pcie_set_target_speed(..., false) in
   pcie_failed_link_retrain()), stretching normal retrain timeouts from
   1s to 20s per call (40-60s across clamp/restore). Keeping this scoped
   to the post-reset link wait path (pcie_wait_for_link_delay()) avoids
   that.

2. In pci_bridge_wait_for_secondary_bus(), the early `if (!delay) return 0;=
`
   after pci_bus_max_d3cold_delay() will bypass pcie_wait_for_link_delay()
   (and link_up_delay) completely if a child device sets d3cold_delay to 0
   (e.g. via ACPI _DSM). Also, on timeout the pci_info() message still
   prints `delay` (d3cold_delay) rather than the actual link-up timeout.

3. Since pcie_wait_for_link_status() is already being touched, it doesn't
   check PCI_POSSIBLE_ERROR(lnksta) =E2=80=94 if the Downstream Port itself
   reads 0xffff, PCI_EXP_LNKSTA_DLLLA is set and `active && !use_lt`
   will immediately return 0.

Thanks,
Priyank
