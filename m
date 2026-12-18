Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616584;
	b=TTT9TJiYbvdelt39uHTa1U0hL3jrgYsE+ZSsaK67atYUckUdeEw3OozIY4BatVTypO+b
	 Syl6s3SH2E6UjXN8s1jeyidCSFGV9OAD+yFcRaXhHB1s/JLpcTKMa+dNhqoIGFnxJLhiL
	 QDUIAMWJXeS6LVHMmIZJDx2Jexc81iBgXSafrtMW2GZltRRo3hcnQkif3vFvL1Ze+vzkw
	 /EhKCDgjOMTz78EPYVu8h2dUnXPI7r+r0wM/mNRDLXuyYwSh+/hPoZJ5K2EhatanQFWN8
	 Y/jHgt43408SV1dIwGPoW0g9b8EUG60WfHLqMqDdW1Bzi/d1N5ZAhfJt8uOnfUOtW2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=gLydU4UdbpGctIAKxNsanRj3iSquqfPeHa1/lV5jI88=;
	b=LDZ/ZRMBqfNxfny/d/P616ir0N5YHqnlwnWY0eovbRdD5ImV1SiDa13Xah+lAg3IdpjR
	 rm8JCkeSIMTJ7IB5S2iTrDVwnx3oT3Gu1NRjqcP90MnXKMTr6BTfXRcD7NwexGzKbHAYA
	 VL++EMsODFgZqwFso9l5qEmAUbzGeqVf4EdKjiVDaUjwTKYYXzZAG+/+/jM+hA/FORwvM
	 9e4MZJ1AtYd+BrmbIQAtSRoeg5TvquErr3TKki+E/MdZ37X6ezF1PixkQptHi4KN6tsz8
	 5eg+WA+dRImQIPidMUZyxLALUXBBAQ20vzZl5gC8NpKsMkVDlceCbVVPZh3YmaSWH9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=af334h2e;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A69AA606A681
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 17:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A69AA606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=af334h2e
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce131c6d29dso2489079a12.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797616583; x=1798221383; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gLydU4UdbpGctIAKxNsanRj3iSquqfPeHa1/lV5jI88=;
        b=af334h2elul9da9xWSfa8vcSZTrxcmJozR5odZfM6hY21Qk81n4lcIoYquN219rIBI
         JDqDfcsY3tSdojtS4GGne2C+VS/wwXeftnM46I2+FlVrmKaLPhkcEibQq1xRuOkLvIE8
         TiYe7kSRpPPM+sMxXm9Qk61Pw/WzXDA/kTt9Zt751HK0d9b5Ow55l+AEtUnzfpqwKaYc
         Ff+asAv9ZcjIX2Ivl+k8ZNsPXbmAPQIpkGKwHrNVw7lt7Y9xZ4b3gmdCFCBOTizjlUwZ
         kKFClJu4IaJ1Sw6CkLyJ+bHU9x4JjsiedNZlhl4YdtDLtZ0TKZ2AxgGfykYPCxIUpieY
         aewg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616583; x=1798221383;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gLydU4UdbpGctIAKxNsanRj3iSquqfPeHa1/lV5jI88=;
        b=T26lLOEWuCLHi0jqZAN2kDedDBvtmYVYRljw08JMEDvk6mg/uorARuG8c/7MUasZuO
         HAuV4xK3LKDCE3NRGtVWqDvsuX26oN4E7FZiddCLBm7EG4Jb20mFgl7rsyWxGNYLfoFZ
         yeEyviEV8C5cnpxb4HpTCc2IqAiBInGKWgSO9R6W//fXS8XmY1kTF+ppoSKcOWAxMQZa
         xvlCmajlDazkmpG3ywnx1qCL86yXED2ILnnz4s40+2y8z0oDKY0SG1o7AyXWUVXhACcR
         DvQhAHod+bc522/JtNRco9HL4CRn7VCZ2Ltr0k8fwfDHWYhzuCuCDh+S21uei0d1VLL6
         uXiw==
X-Forwarded-Encrypted: i=1; AL+hErHoG5g3ZfbYQu+faFSu4Fpg920aIv7jY0B8S3DTowrT5t/m1wkw3yJmDWW1zjOxs4vqPiEU+4s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMh2YGPcTUsTecW2fePbQkTS2XXnGcns+KuPsPlsVX2b8lP+07
	ZIe+XmnCk+gRBw2EKBJYqAJchUEDT0SwSy64mkJKAkDpxD2lB0B5jNLF0461NrAyKJq+gM8Zau8
	yhcjo6dLKm7SoGbEOAHm9wh+c4i3SJedYYA==
X-Received: from pgckw10-n1.prod.google.com ([2002:a05:6a02:8d0a:10b0:ce1:66cc:4350])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:7d9c:b0:3e2:b561:2b23 with SMTP id adf61e73a8af0-42b44ee3c9emr3348054637.18.1797616582883;
 Fri, 18 Dec 2026 09:56:22 -0800 (PST)
Date: Fri, 18 Dec 2026 17:56:22 +0000
In-Reply-To: <20261217-b4-pci-link-up-timeout-v2-1-4a120cfcc83f@amd.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217-b4-pci-link-up-timeout-v2-0-4a120cfcc83f@amd.com> <20261217-b4-pci-link-up-timeout-v2-1-4a120cfcc83f@amd.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218175622.1886383-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2 1/3] PCI: Add PCI_VENDOR_ID_PENSANDO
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

Patch 1/3 looks good to me =E2=80=94 PCI_VENDOR_ID_PENSANDO (0x1dd8) is in
numerical order and the existing pds users already include
<linux/pci.h>.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
