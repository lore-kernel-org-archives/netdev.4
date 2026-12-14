Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260300;
	b=e224qP/vcY5BWauSxf/INf1iWgQdUTfXzpfeaGfqkRdd4sAfg/8+3LcYDt/iXFkHdwsK
	 HOoxUH5TrLkvRYYWPNCNumkFz4k1JD2PspWK4ZIf9vvXm8FK0b4TzXWpdRzP3h61GOzq9
	 xevxhWfglBRdlU84Or++h3DXUa0A/M6MME048RkKkvTRDlkrHUuQhGx45rJsEbQb3l4Ox
	 yWSDRAUnRr5b3VpEBOPG+wBfX7mCgmygdXkjXCDrNB3676EjUYEv179vcDE2Yh7XbATPA
	 +hGEwwp0ObyFXvdYHVxh5BZaLbsWPY+gfTtSLhSfIeLj5ywsdnsUB5GeLjPE4L2WZWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gx30Q6pudhCUqQd8jgGRAUgPSis4DQV0TydKlXI5x3c=;
	b=bvSsygsUoyMiojGA9IJiCvL8nrQdfNV2r9wv0Oi6SEe/C/k4uw+Mt0RyaQ1yrGI2wOeX
	 CxMSyH+cT6OfjANG7i4O8rPf1S8/dtZTX9ZMkEt6PCAFa6QIuCoDgpiH6bd/J0+Ac2ot/
	 6f1zMElNogDxzNhDcizpcD82SWU0yuto+CeCGJM2tT6A3SYeSpAnY50Nh3zoiwoahftsm
	 y/A3WP3JxJJweHjb7Y7wSEdYO9fkZF4RmXs4Ei2yMUz7xve50mfLz02oJ9CDPBp7O3F3z
	 PvM+xA+6zb6c+4J/krp45c/1jOFuxscraUp3ev0QkZtQntoP/BW64TuSpuJGTtzb3KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X/H/tjHr";
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9BA3606A327
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9BA3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X/H/tjHr
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f1900fdf04so17625995ad.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 06:58:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797260299; x=1797865099; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gx30Q6pudhCUqQd8jgGRAUgPSis4DQV0TydKlXI5x3c=;
        b=X/H/tjHroE9G4kN7gbCGLjAK5dz/LlK2VzLSYXSONmgP1yYXtayWliAvN3Of2/ZmTq
         wbCbVqC4zUcmOqxi2u1benmIfcHcLacc8kXzaIFx5o/v6t1B7T4xpD+DVkG3FLh42Ybv
         Ann6PdY9IhJpU0n1VQZB8pr2+hp2NZgKbJBKobxmk9uWvp/rc/2EBqRELlBwTuep85ux
         UMvM9z3NiURRJGvz/88CzlfQTObsNmdLJig9RsW8XgysxUbLgNQWmfARfwglUrmzdROV
         kwwc9jFN5H4X5wyNTfTgVWL2NPLULAzz//PQosWufJ4qPxGWVwSEegNuy4BpoBapvPIQ
         poqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260299; x=1797865099;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gx30Q6pudhCUqQd8jgGRAUgPSis4DQV0TydKlXI5x3c=;
        b=lm+xrrh3KwzF3YIdOfRet900heCQMf4rRGiIGRooOoMAXYj54oLUVlqCELq2StYO0s
         EY0EBuZJ/W+SYdE1juv2ZpTdCUH8ZEadWoTneA8B2WZLBc9FkYSppM6pXW4i44Vs1qMK
         vJbjs5NnQN6gJzpo2zCPm1+ZGvq+ynYfBX1ZI2KxCupSotINDWAQ4jblTMVgqdRY7ir8
         +lmJ8H7sewNN+EKJenH9rIHb1aLInlZKR+uWYWQ7wt7PLCCIZqMZ/IrEZxHadOo5nNQr
         NgzFCUNb8qbzQ982bUQF9vxSPpudwwxBBZ5B18mXaHS3ltvMJxmsSFTjMx+wZESaWqoc
         bl3g==
X-Forwarded-Encrypted: i=1; AL+hErEVJN8fJp00jkW7fpNjyF2SVjrvGYRRRBcqa3B39ImMa46Zthc2kbVARaF4tUezKd+SizhofvU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCxMOyXmep4VKAM6HcQfFEFizM5ee7VSavmdctdH7k6AYDnWKA
	f6XAuXF33bdeMG//SG46O+LHoe6mnahD6107cbiXkelnzr2usxvkpwo=
X-Gm-Gg: AZFdTZcuCTHMlbQORxdXLM7dE9Lyja4QWwTUIx0XM+RGh3nEKb78Gw9+WG5IXPg3rt+
	MgJuePZiLe+HfFai3+J06kWJ2kkF3yLYMMggo64q1oXRkFjcF/mQJv0oMzpLxkYieBURqfTLMpt
	gMUuW92Mnv2IeA0yWF7U0CdR/amIq4Rxew+9XdZDoQYKapKOIluNFf2CJNJ09hzqMWhxJmlKei5
	neXpE9nPzYvb8dNP5uv7a5XP0Es9Yf7xf2XtAocweyAxpzEhQJs6ny8ZiA5Wv/osqr1EWmQrBgv
	HvOfoZpApco8I4QWsPRpy4SAs4Q0oHhpXyVojpRCkACuiXJCzGzr+qhFU+/DjgydW3qawg+C1eR
	Qe75xJiROdsr/XFI4STNO1368K2gJYUopZ6nBfqcw3W4zHpVYCQwxWhIkse3S9t5pHt5y/kUbNS
	7mwms+7LfgndA2znROD07N9y0Xy2PDta5HZMqwUezpLmA/BMW2wJhfzN8MVj+U1Kw5994rPmhS7
	Abtf5l93mLc19stgZXkQVnGRmV26uKAaxXdmt5beX31IF81NBo36csvqkLf6ZWOETE/3q/ZYhgO
	A39lvhYSLEus3vC1RBNfoq4=
X-Received: by 2002:a17:903:1103:b0:2f0:4ebf:84e5 with SMTP id d9443c01a7336-2f4a92dadb5mr55653625ad.45.1797260298790;
        Mon, 14 Dec 2026 06:58:18 -0800 (PST)
Received: from localhost ([2a09:bac1:36a0:108::ca:1ef])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b2d61401sm48565535ad.3.2026.12.14.06.58.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:58:18 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v6] selftests: net: add tests for the QRTR socket family
Date: Mon, 14 Dec 2026 20:27:37 +0530
Message-ID: <20261214145758.46713-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179725916162.3136.2291633406072185535@kernel.org>
References: <20261210114029.32352-1-muralikrishna2444b@gmail.com> <179725916162.3136.2291633406072185535@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 02:39:21PM +0000, netdev-bot+sashiko@kernel.org wrote:
> - [Medium] Running the new qrtr_endpoint selftest on a board with an IPA
>   modem resets IPA's record of the modem's QMI state, and the patch puts…

This depends on the ipa_qmi.c fix [1]; please apply it after that.

[1] https://lore.kernel.org/r/20261209095540.13069-1-muralikrishna2444b@gmail.com
