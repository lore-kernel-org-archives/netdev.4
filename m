Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107938;
	b=bMU3nB5sVx4VIVnFmZrPnUDareNuXlRtcEKBYYCkze5Zx5reraX1fXtm4inyHgZUi5jO
	 A3lmSSC7vuxlECEu6Zfl1zOAdSSXY7CiOOaWaAhTJ9KkiHxyPeka0LYmbe8gB6YBmvnK0
	 /tlpXcnVtXCJ5fj2Qrml0YOgdC03s3McNP/He2s4jmludxR+PjSx4wjqXKgNfCdFw+dML
	 tP6coYAZE337uRN1o8uprLknMTifQcRRo6ClnGXiJPYHiqaleT6b5XkEG63kEiaNZokmh
	 Vs6LkapfHfIxAJdEbWLj0nZgJkGv0cM0IBoeHYfhvM1vsIhuBXyOQh5Vz8i9Y0urWSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5Kk+qoJRym1k2VQyhSG3akUHDs4BTZMmcsUDdtVvR+I=;
	b=k2drS67aQEwlx5FbuZeYR6NkeZv2idbxag9cPvDFvXAfP+l0yb4Oo9v5Cb9+JNUENP9K
	 zGI/7LoVp2HB6FGS6Ck04/eVtU2fGK1vYBuxKUSccNpts/LC9/Gmk2d3wKl8vQuQ0V0zk
	 0cQhhBNbWzlCrO0chhU4Dpj4nBT30+kSCB5GAtSpt+E77TZ9p89gLZaWkBuUna0b/01s+
	 RwMv8ivfVzYAdwxGU5E22yA1ALwhMGJovFWps3fsTz6YNZuFLyaIDaJHzCpNunmxwAx0m
	 q4A1/9tKAFnACJYN244AsWDOTxUaT0YkiKolveOev3SOfzvvapjVtn4GgmVfBW4KMJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=anZ2dFvY;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7906C606A320
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 10:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7906C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=anZ2dFvY
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f720af013eso18398355ad.2
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 02:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798107938; x=1798712738; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Kk+qoJRym1k2VQyhSG3akUHDs4BTZMmcsUDdtVvR+I=;
        b=anZ2dFvYJoKRLrihG0xiQueidAJMua2920/+AInWMj5m7PGVPedRJB3cx8NKGWUm21
         lvLguZF6RUYBt9s9rOls3966RlmEzhO6ApMBIZG4EYfRdwq/zmfQzjvQOg1Zo7VxDP48
         z9ybuS5WBHTKTjS0Ph4BbyztpbwQUK6FaA79qV6x+NnVfsEA5ApFpo91BXpOtK5O98ek
         NRWsU+TFe6Tvrwbp01C7P+oBRQjuhmwK0YplyjCWCINnT6iiyftXMHcFj6erU+mQS4lM
         F5E3veThwHl09gFfK9tUYuN3L74YzAVCfiZP/P0EVEVnuipiDmIGb4b5jlqCo1Ch84dj
         qKvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107938; x=1798712738;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Kk+qoJRym1k2VQyhSG3akUHDs4BTZMmcsUDdtVvR+I=;
        b=aC6pL9HDkSPcfsBOj2imEOMDswy0Sx2BEie+OJOeOLPncb3yXll9mkC+rwhoz8rJMY
         gGpJfkk3fJ30lESybJsIx2T5pweqDK01AkRHHsHSkJNze5mPCo7CEEmE/wIYEdr40QKn
         8Kd2psLVN5+vNjPUGGp2WAFmS97XBqidDp/tAOIKPCd7Y+mU2P5ykCv8tzN50sSBtoqJ
         18vFnlCmBM7z7jI/8ao3W5F1a7J4LACAkodxUjV8LU0YdxZ1FQZW3OclkDeGt6cTDR0j
         586q1FgBnBLwiBJ32vpewMxNiq3y82j5tEDHYztINYnzeUsYC8ruj523KHB13Jpvg1xA
         GEvQ==
X-Forwarded-Encrypted: i=1; AL+hErG7l+C7VmOXyw9LaxzjxwNKb2V1YWoIGDdoxDh1lmehzn6iLknMV7SwS5G0z+mIZ0ZBBag51cU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4/hhAtwSW+tc6lFJrWoj9avmNdqQJr+GZLhOUVUnIRbKnCegM
	XGCyVO+g8GXQxXTP5OR5dlzXq49vPM9p86YRpy7NSdJNzLZySlyC7gu+
X-Gm-Gg: AZFdTZdYwB5l5/WfQs67qDoOnn2gA+uZ2NRRrLcNYvR08EWwJwNFTP4RAnpJF2H+Vir
	/9DBpwCs9iTUr3riOM6pko5LtyCsdtkZx231JCNEGN7T1l7OA7+RM9AlCUEzyFZJsYo+ZgrDO7v
	kqB2hXFGpuF/m3Q2Cjf4ZULuefIjUrzQcWC4XBDb+7HxK6V7KYOZEBzDT6rfCYXg+d7Yd3hUxZK
	yqooNgAXevkqMG951aI56E0Hl6Dqj+bsJ+lhrHmeWi4I7xLgBloUS8sdoDguXHrEsVIOIavk8or
	vlTVKA/fNz4f+03zX8ChcwBww7FmMpHKrXa9dKB266wgt19a9yxtjpU2p1ixhw6XHURK+wjo8kQ
	HJb6bpcuS4iMF8Ui0H3Fi/hHOtIM97hej5qyI0fmfNG4Xhp+YDqEZSDIMmRe4PWemE/xFbxgkiE
	N7JxU4Rqdi9Dvc4b2ByA4un/MpaFxZZtMmzKfnxt9wN+rW+m9zoepTCfDtUUIMf9hWInNmf+ozf
	OAhWJfCeHt8aVll2UsknBHSAY/wTB6nru5b6CBwVWlkttxYHxsfjhIkrFV2rYeIixV9qtaYW3Y3
	RhQH7fZkX4NuBS3J0NYybtNtScZl34bW1AAu9vpx4s2dim4NOcwZY36o4/xLGF+XMBqnnkMNIKY
	BYWs=
X-Received: by 2002:a17:903:94b:b0:2f7:6f9a:34ea with SMTP id d9443c01a7336-2f77210e8ecmr64413175ad.14.1798107937280;
        Thu, 24 Dec 2026 02:25:37 -0800 (PST)
Received: from localhost ([2.27.148.108])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm113540055ad.52.2026.12.24.02.25.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:25:36 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Han Gao <rabenda.cn@gmail.com>,
	Han Gao <gaohan@iscas.ac.cn>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	netdev@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-clk@vger.kernel.org,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Chen Wang <unicorn_wang@outlook.com>,
	Yao Zi <me@ziyao.cc>,
	Thomas Gleixner <tglx@kernel.org>,
	devicetree@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Richard Cochran <richardcochran@gmail.com>,
	sophgo@lists.linux.dev,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Paul Walmsley <pjw@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Inochi Amaoto <inochiama@gmail.com>,
	Chao Wei <chao.wei@sophgo.com>,
	linux-kernel@vger.kernel.org,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Chen Wang <chen.wang@linux.dev>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH 09/12] dt-bindings: PCI: sophgo,sg2042: Allow numa-node-id
Date: Thu, 24 Dec 2026 18:25:30 +0800
Message-ID: <20261224102531.2999727-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261224-sloppy-stoat-of-joy-8d669b@quoll>
References: 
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

Hi,

On Thu, 24 Dec 2026 11:10:33 +0100 Krzysztof Kozlowski <krzk@kernel.org> wrote:

> On Wed, Dec 16, 2026 at 08:45:42PM +0800, Han Gao wrote:
> > Allow each SG2042 PCIe host controller to specify its local NUMA node.
> > 
> > Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> > ---
> >  Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml | 4 ++++
> >  1 file changed, 4 insertions(+)
> > 
> > diff --git a/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml b/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
> > index ab482488b0475368cd85b86698d6f82d94eea8c0..8259d46e836ebb30227ed02e98b38d08200c9655 100644
> > --- a/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
> > +++ b/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
> > @@ -34,6 +34,10 @@ properties:
> >  
> >    msi-parent: true
> >  
> > +  numa-node-id:
> 
> : true
> 
> You do not need to redefine standard properties.

It seems this was previously described in numa.txt,
but that file appears to be completely gone now.

However, of_numa.c still uses these attributes.

$ rg numa-node-id | grep -v dts
drivers/of/of_numa.c:  r = of_property_read_u32(np, "numa-node-id", &nid);
drivers/of/of_numa.c:  r = of_property_read_u32(np, "numa-node-id", &nid);
drivers/of/of_numa.c:    * "numa-node-id" property
drivers/of/of_numa.c:  r = of_property_read_u32(np, "numa-node-id", &nid);
drivers/of/of_numa.c:   *  "numa-node-id".  Any other type of error indicates
drivers/of/of_numa.c:  pr_warn("Invalid \"numa-node-id\" property in node %pOFn\n",

$ rg numa-node-id | grep binding

Nothing

Thanks,
Han

> 
> Best regards,
> Krzysztof
> 
> 
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv
> 

Sent using hkml (https://github.com/sjp38/hackermail)
