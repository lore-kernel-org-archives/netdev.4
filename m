Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971909;
	b=f9lbsxT88pIScEB2OloBro1vtRNJxqKr96wlbLCzVLaLwSn3MlbH0H9rN4slxebVUqJ4
	 LTWD/jH1LNhM/cX7O1astmhreOps7val2ZXTT+a4DRBYxmqqI4QuYga4rwZlQ43RNEb02
	 xQcsTOQ9OVtvBKoEUXwoMe6X30RaaXz/Mlm/lvHza4M2brd2ahUYU8/sUon1Ba5bvOd2O
	 /R7ruJJGXnCnhurTERmCZsGwdSnAlT5W5ugtlnKqgtx8OSqBxeH2XwVsFY2IhvH7hH265
	 AyC6AHvH+uJXxwoMaLzvP9qgZ1yMkAAgchdjuyIFgMTlAiMjoTZqMUt5M/Nrk3N/WMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7tq4wcZKGZb8wxUvpkMlniRd6ILyNpGX4q/dvtu5/JI=;
	b=tCXh7BpMtu7/F2E4WN65Z2ClTcVAaBRqF7DFPr+oG4junRx9rKUS1ksK2AcSzlZvcbHN
	 oNhF9dZVZnhm47fxo05hWNQwD7Rp4E7t4le0uGcGTsLrP8gE0prXu3XdhBEawpjrIGxW3
	 jVj1jT581fIim/KAR1P9oPJ6eLJ5+vfDSQIdzp6rZ7aQPZOjL1UZKNvwwumPQJEiKQgp2
	 dGlVNnhplmULlADUhiFegRbH/lnGErswMYCEiVFJ1x+WUOjKWA1VAU2iKpjKZgsbwJzvF
	 gyfjrGMAhSthZuVPY9c1x74CRXzH8YsrrTkPvB2z62Gr+2DodHAXYwD1YQt/3cYKWZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=B9lDsFQr;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA449606A336
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 20:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA449606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=B9lDsFQr
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c59b602888cso187506566b.2
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 12:38:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797971907; x=1798576707; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7tq4wcZKGZb8wxUvpkMlniRd6ILyNpGX4q/dvtu5/JI=;
        b=B9lDsFQr0r5178AE3yNsZRcz6nB/asX5NrCuzjdMSgxVxop1AyrIw/ODhm1YT5To7j
         VL1w+c0lOm/nJimijNZ3RdStxzdnEZ9pitgQn9rDE6jwGgwmqy37s1XsVqPo7E042huH
         1ELmkFQj+gaEOkhumdq9ce+OOhjzkRhpWUGP4mEhjlVCxHnEbs55/vbezei7yv49Jbcd
         0ZAkr9B15OA1E7BNwnTISTN3s7ELURWkd3uj/V9q6jbwskpKB6CAu6ztkilkquNp5wqu
         vR4u+PDFJa2oKZgzJmpm0HSK9wWu6GQFjeDR2nQEM5AT/oMb4awDXogZpbjNZzOQLfqp
         UCkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971907; x=1798576707;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7tq4wcZKGZb8wxUvpkMlniRd6ILyNpGX4q/dvtu5/JI=;
        b=BrFZ1rFwpov7uogc2URqrY87caHpEyGELcR/pIz65Y1iiMFeO55saNBjCMR4Xa9z4V
         nsIRqaXvs/rozhdNTDnwiJSbIfakQZLppWmsBj7nbpO4wYfAfJDj+G4lI+iXiDzmiC9c
         arsmLo8pWuIAwEy2WB2U6v2Z70a4p0vMiUNq6fOPIF2JLQTzjyA6/eJGyCAHfnh9K0Jr
         OmP3t4rR4PmIk5qC2SfoPBrUzpGMBPqxOXT//Qs9bIxGb4fSO3qph/HMzWQ0eP/41aPm
         bGoQOQdnAJbIjltOT/APrP1H755aaCidEnvTKpyTVD+LRYe80QqB8FdIqh2LDkV5iRHG
         9GdA==
X-Forwarded-Encrypted: i=1; AL+hErFaZbc66TownWNCwVkyS8BKhs7Rydz0n0eXSfGrSIgSPRhdi94KlbIOSw2fSZMSkvh7CP1PWwc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaqvmK51r7OaPMgsNEclNGNzVHs7iTUVzmhhovvRwh2Nr0Imm6
	CvPFLPeirshR98ojwEmtOQEX+NfNEbA1+phbczSCXnF+DmEKZK6QJ/0anLS9m8+cag==
X-Gm-Gg: AZFdTZedykvrXA8viUlIZF0Niarh4MN4fKgLh8mwsLQJlcKHFvErybwFbonSofIZ7B8
	U0ph5CE6ojscSOC6KY2VtGoe7atArbIjvkRHg48pQntrsaAhEq0tpKQ1Te2cxegz5+OakC5e3j0
	9dkHa9nYnL9qfp9f8jcWBjVbz6znqLGYzRn7BBbO4u5Q+UNaZmaK8Y50avri50UevRhT8zvumip
	f8wVRw+Q0setL2b9B9XEUISnP2ZcZ/TxNISlbj9fVrEUfTII7LTplwUmgP9N1VcbemQkgD7bujE
	23T3/MRVaAEOx/zhCA/2D+EvnWqBml9qHeOphAxniepxw/nFAUJYg+hBAIfILezoRgvPbrrAjR4
	6q0B6cW2n8gRbH08stPHDmc3ujp+v97mOzwTYOZUcX8afOy6VpaYSeePkqseXUBcSVtR5PO6HR2
	chLR3zfkDok3cfcvzzPAp5qiK7r7JAhthPTXQfqVccNC8QwRtZ8LPzIKXPbuBP/Jn5piuBWjm9B
	bF+TWOfPvxtqcyLs5A5k4YbOkl+vt+XLjphzGAnDtWBgAj7UNGXF1oo42ro1Bfwu3/JFRYTSG13
	3yl2OwibuitLzRMfq/A0o65EQvLnhZP2v/HQv4K+N952TAzyLW0ZHiulNd2H9qtqYdFqMQZwe0M
	LUCC6pPcx1tHgdcJV7HGsUqMZBDVdAbrVl2yLKt3401zt5JnKuzSieRfG7fUDeop0Pgg9x0vc1t
	XR4GYhBAJ7+XzJP1O0kdlRTWFtBEz9NHaxHXxVctURlob6ra+QYRCuJzFUpO+vTb4+mVZroTvZA
	V83zMNOWATpg4bdmj5W4pEquJwPISmhf5WEMA46Eo7NYvUo1TB4vviNhyh9AqbbfpKPh+wKQwvE
	9/Gyq5XZredLaefHAMbtyLIeDNLfUA8=
X-Received: by 2002:a17:907:86aa:b0:c59:894f:49d7 with SMTP id a640c23a62f3a-c59ea92e7e5mr222433666b.40.1797971906989;
        Tue, 22 Dec 2026 12:38:26 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f2c9dsm267452366b.32.2026.12.22.12.38.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:38:25 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: kuba@kernel.org
Cc: andrew@lunn.ch,
	olteanv@gmail.com,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	paweldembicki@gmail.com,
	joey@tinyisr.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v4 0/2] net: dsa: tag_8021q: undo failed VLAN adds and a failed register
Date: Tue, 22 Dec 2026 21:38:23 +0100
Message-ID: <20261222203823.3013120-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219174515.5eba631e@kernel.org>
References: <20261218102258.3270851-1-julius@bairaktaris.de> <20261219174515.5eba631e@kernel.org>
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

On Sat, 19 Dec 2026 17:45:15 -0800, Jakub Kicinski wrote:
> Looks low value, no time now to review given the merge window
> Please repost in 3 weeks if necessary

It is not. I only reproduced both bugs with dsa_loop and injected errors,
and I know of nobody who hits them, so I withdraw the series.

If someone picks it up: Sashiko's point on 1/2 is right for vsc73xx and
sja1105. A tag_8021q_vlan_add() that fails after its first step leaves the
PVID it already stored for that port, and 1/2 does not undo that.

Julius
