Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447125;
	b=cMJYkUA4AuuHvq8dZ+Tc7EejpIJjhbinqO55Hg+Suv1RHGNVyLLmSgmm9dWBX0QzfPgm
	 QhXPLo26aGOPzGpyX8EDQfnSLdSadaTPy/g05vr1ztWT18WeRfeWugruZcnl51/OsAQy+
	 8A2kbUMUdGRgficRc6KdGbYbpCloNQc5ZeWVtSnJ8bJpLLMZUaQv3Cx4UojB7TaMT41nz
	 3DudYhus/vpHZYFcfJD+2UgMylSwd4YX3ny7WZAf3Xvf20EemymrUtacxfhEsEKVcxvxv
	 5Em4uiNSEWpozQ2CD6uUYdJOc9nzTOvHByWdAlqnydnTl1qBaLWEbGGh7LpLW7na6+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KF3SoPpYyruRXLGYF81rYIu3PS+buKJfULVroo12+iE=;
	b=LFTGgkJ36isLFcsMQWPVDKx8Kad5E6q5hXYx4e4GJqk71T+iiUczfqI6F03ghQxqFmAP
	 e9Nf7ThJ1708q+56APx2mdoYfmLBtAnkyD/KyPeXU5ixebrbRMeYHwEV2SxjA+p0vpCpV
	 JsMMfqb5Duj/HC0hWK2rAgsRiac8Dd0Pup2CJXSPTfex5yolbfk/VGiDJx3jKe+5/Qfwi
	 s598lKtYwSHSgyu1kYnvZ0Qs+LQMtbUnZXGOu4H4LRibp1t3JO0WfZSlGv/iMse5NH5MX
	 jyCJTTRzx8Ln0yYrHn4lnRMT0kXbnQfinRzBWIoe4vnej0LvhZYYgAyW2H01l0qusBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKZlCxBj;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC056606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 18:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC056606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKZlCxBj
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b9619b0d0bso78522a91.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447124; x=1798051924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KF3SoPpYyruRXLGYF81rYIu3PS+buKJfULVroo12+iE=;
        b=PKZlCxBj7fik6SBBKvduO7WbUmmOnNFZHriw1BQOURC5SBq7D/RUAvz2xtw+ZuZi8X
         f48eOjSVew1rxUtF4J4I+e3Y4QxeF3HdexNV5Byo4S4hpnZ1YlRVNSlLr4sUIbDdei7F
         3iQQW+poO4zLIh+He4Cz30jJRUo4B/UzJn/KTb0RUaG5fgLVn3q68K4shkZtJo3Wl/ks
         rTQUNB0KEKhAdn3oS55hGdWWRvdRuVr0ZhWDMvSttCnNd7b8jJPNGMlDoidiRkRvl5fh
         T9MqNveDJ5mNQld/EUrh5bCy20YsJ22oMIqgawEC9/AyhqsN1/LA5dNyeZHUYOlqzeWQ
         3S2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447124; x=1798051924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KF3SoPpYyruRXLGYF81rYIu3PS+buKJfULVroo12+iE=;
        b=PMXVPe3dq0+7hGSYfFbQmjB4O38T06HXTm0cupNR7F8e5HzvzUx5596ehp08J6OH6e
         J3n7cGVIZgH91Zqul5ucPl2fiQMuSF+ay/NcG3ALa9M1SWM6pOkN7Vw4P0jf/UsMm167
         F8EnfZrqoyL2k6lBJ7qIpAOO8gk+R00JNYPAMBn2TWwrTQfLCpmF2enhcvhBOYERFPx8
         kG7bXdRl684eoh9D2okTWwEZG+oljJiXMnkQUwaVDkzbPcncISViT9hANnxa+HCJhKBT
         fJn6Nk8CMOQxFh9DS5NZeJ3sIivgLHxJlAZWcFxNMoZMLKnSOeNiNNYJag1hfhZ39LaT
         ZtQA==
X-Forwarded-Encrypted: i=1; AL+hErEV+lTC9IwIXEq7y9xEvsHoEWYcThIQBDvMpDlguhvtqDpwHI33A2eioDb/mXhaIECjnsf2+4A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNKu4PJpniDbR3L4zSIoR7k3ISwVgo9ukfJV2uSXGEY7sByZRi
	kiNrTqulJaMyR2qNJfsnDLDP/b/JcXLwWN11fZIncRHxWQ9mXxJ5dZLe
X-Gm-Gg: AZFdTZdGyOZuzO3Qb+3Fm3LtmS2Sn9kawK1qJFAbJcbBEOLKLQCOvkdiaY4VhgNIk1U
	vMxoAQxXjMUhjIZkpSGK7pWKt/gknfEA+ZwwmMpL8oCC3Ba92woQY8voB4QvjF8/8cBLrpof31u
	mDYpEuwJL3H+skqPtOgX9AiaJM/G4BskG4VXY0OUWuEqjKaEZjJ1BJEXOod6g5mLpWuVc7KWudV
	wdctHhzm2D7CBF2yA8DBhefl83/QND/9Wka2yS/5WCWFS/69FdlopXKIPLKVfk1KLaUTaz0aKXh
	B0kf5qRbvjWhsBKTwv8LU6IdxvougWd8PV2Hdd7RDPDD5LzUcsO3cn8aJ44m4DtvRpm+t7LUaz5
	gEcVC056NJiJAWkxFFmB09FJL4vNue1AffDBaCKHJLP6jcXNr6x26yjKtOmqpfMeVAUsZPgkcCp
	7RQx2MVg7vqwr6B/hq++FraBFIFOyJt+Cd6fNx0Of/05BHH5eLsfIlnSHCsWE3p4VeryQcUN2Aa
	uU+7GDdEYbHGXgyMw72JgNgIEHzk7JeCZ8oFFqMX2JTluXTDGHloj4zvMSowwklqI5FtGZWqeWh
	3/t4SeWaJC7/PZgApxt/F7EtZj/UhH7Ym31U/2TWC0MV8NMfeQpJvLUht/yLrJnxNq+/O1Q95R/
	sIThFmJm5bxyJt8N539YNIg0K
X-Received: by 2002:a17:90b:4c43:b0:3b9:3017:2b59 with SMTP id 98e67ed59e1d1-3b94c9e5f54mr2935592a91.59.1797447123677;
        Wed, 16 Dec 2026 10:52:03 -0800 (PST)
Received: from localhost ([2.27.148.107])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8b2f9sm3651637a12.23.2026.12.16.10.52.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:52:03 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: Conor Dooley <conor@kernel.org>
Cc: Han Gao <rabenda.cn@gmail.com>,
	gaohan@iscas.ac.cn,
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
Subject: Re: [PATCH 01/12] dt-bindings: soc: sophgo: Add the dual-socket SG2042 and the Pisces board
Date: Thu, 17 Dec 2026 02:51:55 +0800
Message-ID: <20261216185157.339088-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216-skimmer-blanching-56ef0d77319d@spud>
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

On Wed, 16 Dec 2026 18:16:55 +0000 Conor Dooley <conor@kernel.org> wrote:

> On Wed, Dec 16, 2026 at 08:45:34PM +0800, Han Gao via B4 Relay wrote:
> > From: Han Gao <gaohan@iscas.ac.cn>
> > 
> > Add sophgo,sg2042-dual for systems with two SG2042 sockets. Pisces is
> > a dual-socket SG2042 board from Sophgo.
> > 
> > Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> > ---
> >  Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml | 6 ++++++
> >  1 file changed, 6 insertions(+)
> > 
> > diff --git a/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml b/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
> > index 99194d8721efd9753506137812eb51f2aaffc3dd..9c6bc4b1d2f366222fedeeec4fcc367fa1e017d8 100644
> > --- a/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
> > +++ b/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
> > @@ -50,6 +50,12 @@ properties:
> >                - sophgo,sg2042-evb-v1
> >                - sophgo,sg2042-evb-v2
> >            - const: sophgo,sg2042
> > +      - description: Boards with two SG2042 sockets
> > +        items:
> > +          - enum:
> > +              - sophgo,sg2042-pisces
> 
> > +          - const: sophgo,sg2042-dual
> 
> Does this actually serve a purpose? What will ever consume it?

opensbi needs to consume this node.
In dual sockets, the time is not synchronized, so opensbi must handle mtime.

> 
> > +          - const: sophgo,sg2042
> >        - items:
> >            - enum:
> >                - sophgo,srd3-10
> > 
> > -- 
> > 2.47.3
> > 
> > 
> 

Sent using hkml (https://github.com/sjp38/hackermail)
