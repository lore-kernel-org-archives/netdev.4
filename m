Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618472;
	b=xPIh0DIZf/XC7f6hXFJLRiJ19GMYwMSADNHZ8kg3Q2UpTR5UmGR9KqeLMJDg+vxxvHn2
	 3XGr1bTaIfJzARg11JRIXQfvqUiSkLVnZX71tgh6S17PSPgwmJc+PGK2hccVONd0sHsXR
	 zBGQGBL7Kh/XzLn8V5UJ5cwHmIMC13Dzmpf1XxLXCn0EESSbkLqNvbabwFcOsXwyKr/P+
	 kexZ2mvr70NdvsPp6gg9leqzXj9sz0EjI+Elec1eUeAZ4k0AoGQ65hOapionk/6ELTlDi
	 x3aHH1a6zlCnGIR1UgnlvOqPWdbSNYyiOWQwTd8dxApJKZAJx+o9C4/bj2+x5+OxGFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RgLHmCdRtBmXsow5YznTtUEJrAaRnfHl3s32noJiHug=;
	b=cGjg8+Cn2h0uikuUG+877Xye8gSm7hdoULTPeQalEJnO7g++A419FlKQf92SAEnvVxKf
	 LNdXlrxdqeR7+axJeGxdpOROfmx0cLscUtC7DKAXnp60OaPW7n0JSUw4/F+s5xPTkJK/H
	 l6w2e2teym5QTau5+S6/+Moz8ejKJ53x9tfymMGSwFxQAd8Mz/pmLSMPYfIy8SoQ/R2K3
	 xv4KB7+jmJeh0eC4yTecHPwXxo7OX+csi5ZjRUh7l2sqM3ZiySMzUwI+DQGGgC1knF9ij
	 teDAcUPULpcz5GyIAtpPB3g57gBdhc9pp7dAVnAWzeoYBHHtOBVJEsxHVc53TK5TATQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ExImu2OC;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060BC606A6A2
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:27:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 060BC606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ExImu2OC
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4e778acdbc6so3256164b6e.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:27:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797618471; x=1798223271; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RgLHmCdRtBmXsow5YznTtUEJrAaRnfHl3s32noJiHug=;
        b=ExImu2OC1FPZZ2qOqMh+YRFQVENzwysvjj2oW7S9hE/qSK8QDBlskf0CO7BKG5vzlJ
         M/314hYA8dHKzbzg3ikauMCitrwuWgCDHvPjknjEpxyKLuBNaThCnignZ79q05giUBaK
         39YWeciVHjQQ4Z05LNkru1bkpmwOgDHooP64DchMGhpJWkfLotETqPLzwek1DJsfPaZ3
         eAXs8ngohVoPG37m05zUc6bPaHnzNXRuLm3mRnPdF8k7NGw5i76kjgZdZhZ2pd1GHNqR
         IQA6xU7GINVWxwj4xVgkOrZPF0jzvh1YNUZTatE23EPSSFvtAPBxsPqUJgNEnwxLLH0P
         Om3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618471; x=1798223271;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RgLHmCdRtBmXsow5YznTtUEJrAaRnfHl3s32noJiHug=;
        b=JYwp9yJ20BNsBjuTlS5+fOj5xCRprqwmk2GivmkRmUV3o9AVvI/QGJdWG0Y5y+fgWp
         yBxISSnMc+okpRZOJsFCyv+X7S5IIog/Ep0Coda/2hNufpdtnJWQACUmqN3WQ4Paufzf
         WdSTGPbudD8al5nUTQsW6pEYrD9mgCspgZ8RHMz9TB1JTGHHHOVQG6uhq4RuwY1Qpbm8
         zyxZiDGRWdp2PoQgopOqoNpLX6unGrKSbWK3Iz91JBwE+Of1Jbn7k0XzIQadFDiiTBF9
         zakh3rIZspjh+Z0SljAL64rfDAwQoGGSjvKhd3BmCZr3Gd9qoURDsAxQEWOEthd+gY+Y
         rPeQ==
X-Forwarded-Encrypted: i=1; AL+hErGR/uENQWQUTQzfMNGnTkuIUp/0QdVN4wqUL1AKH8g7Nq5KuAXeF1dGbfdUqDuao+22oSN5ffU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAUvHWn2vhjQceRPz2x9YtoGku1zKyWcKSgOkvR3DimOISxZ0I
	xrZGACuETmoiXojlgV+RF94b+g2zRY60+DrsgdGN4KgtJT9PFPzvKrq8zh8GeRNJbxDKMjQvZM/
	2BXhWumUFFJGh/8rq7p4YOBIwTgWmhihPEA==
X-Received: from iohp25.prod.google.com ([2002:a05:6602:24b9:b0:9e9:e318:2af9])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:2389:b0:572:75e6:1d0e with SMTP id 5614622812f47-583bcc414b1mr2496502b6e.5.1797618470789;
 Fri, 18 Dec 2026 10:27:50 -0800 (PST)
Date: Fri, 18 Dec 2026 18:27:49 +0000
In-Reply-To: <20261217-b4-pci-link-up-timeout-v2-3-4a120cfcc83f@amd.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217-b4-pci-link-up-timeout-v2-0-4a120cfcc83f@amd.com> <20261217-b4-pci-link-up-timeout-v2-3-4a120cfcc83f@amd.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218182749.2253560-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2 3/3] PCI: Extend link-up delay for AMD Pensando Vulcano
 upstream port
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

Hey Brett,

One minor note on setting this on the parent bridge in
DECLARE_PCI_FIXUP_FINAL: on hotplug slots, board_added() runs
pciehp_check_link_status() before pciehp_configure_device(), so the
fixup won't have run yet on initial hot-add (only on subsequent
DPC/SBR). Also, clearing `bridge->link_up_delay` when the child is
removed would avoid keeping the 20s timeout on the port if another
card is hot-added into that slot later.

Thanks,
Priyank
