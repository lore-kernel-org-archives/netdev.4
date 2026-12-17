Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545685;
	b=X/a9tPdAXz/1RPPifRw9b3mWnU0MC86b8JVu2t6EchRd2n4En0xXDC75iu7w4VXzoz37
	 HvntkDPgIiU39ut6rHhCrtQzWC/jYF4mZfapGgP6e7Zm09dsfd4QdjwW6FDO4LbRgd3sZ
	 Q9JrOfIhaR9JE7IfPYbocTHZ9OWDh6ECjakC/QxOdR+UJw7v2dtOGGRXgl0T8DBE1tDxp
	 g+WB829GixOq0wqgCDu8lyhzMorPj6AKHlJsAsiot/+uCd7UqqasvI+6tIVCPbDRBlMHZ
	 qclP+XwdreM30oKgUobfVJVQyq8jXclviHPWeLNTvaG5crYoF0IWcwcPThl6UCaUuXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gj6FO7zTGcJAh4UbSQHkhXh+oHEjbifuzcmMEh74mfg=;
	b=eHS9Cbz5prB7kg+G/f+wOym0//bj7r5lmwvHA+7TSnlDSzPs3807LXOUwgbK1P2m2nxQ
	 e4EgG/iJl1mOauExYBlOheGFt5PgthFfnYU5H9yCQgRbiSbEp2jBEej7Pb0jZVHafCYcm
	 DDQabgdemfO+ISETP9OiDzKbhrMI8kgJZsppBnHkQzgWuPzj4MMby41dK0479pYCoKiR9
	 ALqLl+2J5ZS2XewQdJ1IzFULCY9U2zFaK6V0xAHVZ1LW1I0BsZL+RZ+mXioUGlCpu1Zxt
	 ANF5jyl57etqOxxHpz2yWWGExuVmVGTQClDowACJizrUzZgERisZ9LdeAjUX6ICZN9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cAA2uWmg;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0713D606A323
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 22:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0713D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cAA2uWmg
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b5b4497e3bso10591911fa.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797545683; x=1798150483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gj6FO7zTGcJAh4UbSQHkhXh+oHEjbifuzcmMEh74mfg=;
        b=cAA2uWmgQX1XGCVcJS1Vx5ret4mH+MxOmk9d6fjX05FwJExpHKYrbOlwltj12QP9vF
         y6WsvInrXc5GXf8IYP80idOyuzZn6ZwQMe2W5BQbV2Kz+NfSLltPINXKbbdH1dU3FOd7
         hvpJXWIgPkrLwSB0DxaC4ZXz1HBdqip9xW0Ns+Ch3sJ+EF6JCfaS4k+9GvinmZsEJrsc
         RwMNg36GypNy80UKxO3q7ScYAEpqFnj5cUl7/VNBMsqpGE6MXo4eUCD4xgW2M06/sOqu
         OQ0VeUV5DxVd1GnIWA6VtF/mdi8VvUXD/t2bVfJ7inmGiKIZUNoicH+z0REJJSZJTyBJ
         Uvtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545683; x=1798150483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gj6FO7zTGcJAh4UbSQHkhXh+oHEjbifuzcmMEh74mfg=;
        b=rHSpc2yFYUAHjUiprsVE3FVDLbgFLD4yIbt5uNNJ1xrmHdytsN89qcg2CuumLL3n8R
         w5/UjPkRgtD68zgWe6XEl4D64WY6wfNnwlVR0EtjMNurcBFeaX7vkqOeWYet1EX5qGuO
         yLb3Ijh1zspcT7ktmqXe09/d8mqsXWZwXNg+whTFcCSUsBqti3TyMKbw3gixZjnMgnhs
         D/l1tQobz1iNsOM9DiDrqZsTMXYa1CQ+lZ++azbMTIvPoe70wjrrd3yTvkO5k2doB+Wf
         Rq8ZX9Hzv4ZKq6Cy9v20Jk30a9WXTpxTVHaRtmAxpP8x2t9cPVY3hcoP/CzclrSyqQ1S
         h2fg==
X-Forwarded-Encrypted: i=1; AL+hErFrGy7eHEEuLhPYgmTikke3GFpTjxEghZH4AWEoQrs0rP2N9Twj+uhkbfy9rZNR+4OZa/WWF04=@vger.kernel.org
X-Gm-Message-State: AB4q+uFh8wbt4n8+kQHifeYqtp0a2yX/W9VqzdxpJGqfV36nudwAecFs
	AG/5ydTSqIn/D1GjZzD8rVd/TrHqt/lX2KmA1NdSNOeVxe1yGkV6rTSY
X-Gm-Gg: AZFdTZc+BDBfxG9vFsB9xd2DAVTw1mJiYigKsQeaWfQYduZQddqbFMwi8TaYwj0tkDv
	RYiLXx1kqm9MHdGbooLGspOkrrme0eeNzVaKPcnN3K9U3wLS2hqmgmVkoIgn4I6tJVghBL+d2QG
	CVEmh+lG/n6MPFIfuRnZ+NX5zhlxVrPjxe/FwJrH7ONDrZjdb8S1S7MgNcBBnIx4gyEPTCai70D
	IdX/6cvnMPnW37ffrdKPUKfTR0pA14gaiT0jADKfj+RJc6W8PPw1wbigF60BTk45wkfTZi990Sk
	Hu9ugpw48cE6a8MrqOmH3WM3HcULipyQSpoVzapfqwQVLNEmrLi3le4TP2UbFlbkTvfpnMs7nmD
	gsl64XrBjS+s2F6wSz0KOJbxb6BIBTV3mvVN9QnWRQq/Vegz6OtKikmqNpX0ZvZYLDqqZOtj91r
	MDFCBosLA8xAhwCb0hoHS0/49cD3/fPYh8Uo6I7E5tXPQNmY7zMHlI7/smkFpELm1BLX6vB2eLE
	DyBaz8FRoXe3BlqCiiO6nyoKHqnpaTZSmplt1f30x/62SZEEIu+/UZuVJXLcQHHHdhQQN5Cnok4
	WisKyYgtdSEzSAWk7PtcKZEMmKIXeMnizvr4KJI8ctidBpwL8SWhqbp93/RZ+9u5LAxtCg/vLm5
	1gW7DYJRo11OEimIyo3OUjcJpUSkjL7/7PmClH8f5+6RHinRElkq0pzwz8AVZLvwOByoA5nlgtl
	u1GjzNEsG5f4d0ZZK/pWUhobmmrkpaN84UoavxqAHyGWHu9PcfbRPI
X-Received: by 2002:a2e:a912:0:b0:3af:f7a4:d26 with SMTP id 38308e7fff4ca-3bba1c54ec1mr8847831fa.3.1797545683010;
        Thu, 17 Dec 2026 14:14:43 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bcb63d341dsm1338341fa.12.2026.12.17.14.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:14:42 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Kalle Valo <kvalo@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Murali Krishna <muralikrishna2444b@gmail.com>,
	netdev@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH net v4] net: qrtr: smd: hold packets that arrive before probe has finished
Date: Fri, 18 Dec 2026 00:14:37 +0200
Message-ID: <20261217221437.1661201-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayQZCLqM0LlHuwE3@linaro.org>
References: <20261210112606.345505-1-gabin278@gmail.com> <ayOy1PRglNF94bO6@linaro.org> <20261217123138.1270980-1-gabin278@gmail.com> <ayQZCLqM0LlHuwE3@linaro.org>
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

On Thu, 17 Dec 2026 18:16:56 +0100, Stephan Gerhold <stephan.gerhold@linaro.org> wrote:
> Using a completion instead of a lock for the initialization race could
> fix both problems I think (untested):

It does. I tested it on the same two kernels as before:

- Lockdep: no report in 6 boots. Your first version gave the cycle on
  every boot.
- Failed open: I made the open fail while the HELLO work was waiting
  to send. The send now fails with -ENODEV, probe returns -EREMOTEIO,
  and nothing hangs.
- The modem came up fine in all 19 boots, also in the slow-probe tests
  and with the ADSP running. Modem crash, restart and reloading
  qrtr_smd work too.

> I think this should only happen on allocation failures, right?

Yes. Only devm_kzalloc_obj(), devm_mutex_init() and the node
allocation in qrtr_endpoint_register() can fail there.
