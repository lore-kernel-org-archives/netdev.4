Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798094020;
	b=Qj2onJE/ivkzAzrY+AhqkbrN2pKyoJjf1U90vvs8Q1NJYiKZqw9k2Md5k4VNKTz9DBhA
	 3ASrhi8UHBIxPKA+ynjgz27wH2Sw7Bu436tR3CGOEE7XqHALzKfFLnStjRHghdl5UCMPK
	 Kz3DLVokKBZrLOEWjIWS8OqgF3P25MNT/tyZyi5SI0P4/KYFICIy+bzGPN1Jg1YcX4hE+
	 oNWMjMHGAxnLj2Tazm1R+Lx70GpeUBPg8o0COqvivP2jpARMsQtzm9ceFHBeGKYCco9PD
	 0iXyNxjmPp/2hj6TrfKXfPgvVdY8Ot+EMrAGzMrpQxJDyj1VA+wwCdPlqESXTPaTRSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/G928/pKFk2/7X+PiplzkI8u5xq7AYw2FQ3+huU5fK4=;
	b=XaMUqj61lVvyFvm1zvLi97LwBB7cEFohynedlLD8LM5lcI+WwUtb+bJG4ym0tjxY+dXi
	 KWBHK4qV97HlkHLbcyCW3PYIQnk92nO21C8IJGYmrlWfJ0L77o1xuhWqwuzZ7QS6ciF1B
	 2HALxY4hzZqLn+jhaeE4iHUBoPdfNzKsv0FszxF7C9qeFVdFHfIh3R76mkcHmNO5ciXZa
	 +jEENDuIT9OaJ/+9/ipEgrXVplShCoujGI+KBObdle10p09WCKVcqHjitxGvh8pnGKPW8
	 7M0rZyUUJ8BW3VThRQwZg8mqYQrStnwlZpdy//gn36+wn81xC1S4mm9SBWyNCl5gsxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U4mXI440;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 096A3606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 06:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 096A3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U4mXI440
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3617631c88.1
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 22:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798094019; x=1798698819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/G928/pKFk2/7X+PiplzkI8u5xq7AYw2FQ3+huU5fK4=;
        b=U4mXI440LoNhpQt2UPZtLbLqrP4ON0aCWNJLsmtym8J6Z39CB1PPXnkLpiSZSYiXm1
         jzsJSHguUZvhrJs5oQSCcqyj/T5Uq8ViZJ2QAukGILbkv+3B7aXyi47JIZVTHjenciSW
         QdUfeu4l2XjhfDdYr14x5wDIcEkN5gNvTjxTjVXLxKOkWnyu7e1+okqfoXtG704r0meH
         Tm2sHdhCNNByYofQwNi2xYdrC81UizAiB/uFqiLhPnQpMSgHkpQ03zdf0/kYShcZknW9
         yRRKnhA916z7OW9lNSREp9JzzTh+sZ7/9tfmyzwE7BrADeNADGM1op5uoAQM3tcPVPRP
         siGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798094019; x=1798698819;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/G928/pKFk2/7X+PiplzkI8u5xq7AYw2FQ3+huU5fK4=;
        b=2bYsO2Odt33HA4mwMNdTAkNKCSBiBjKQ/qp4wiYZUyM8lkBAP7hMgPzXy/kx3CadwW
         BShhb6E0Dnw8/00Rtmx9b7KjWVSvI9+KL53NIIHKeYqCQU4npyRxvKDIkiOHvZYQWTRD
         0df1NVO4YDq7Wk2tWfxYqu1BO0vHuyT226/e9hyqMiec95SGupZpTLpBMShQJ3/7hzmL
         wt84iuFCWF6PyivB1YH42yteyG6wD2YEK02zv3WcJIxgoNav4ofu+NB5dKugvFOqSq4f
         Yn2Nydf1AAHE5aNRCbqC9pIgAjZk7wcjrCBN/5w1AzVRdDPZ8aypGNXsnAhcWHPGweT7
         pOGw==
X-Gm-Message-State: AB4q+uFkz4vjF+l6kV9YVDUk1QXpVheLqFEL+86di9HuyyL8KvcVsQXv
	eWotFr3IhJAsQX1LIytiQ/HKd+TJMPet5y+vdiKmOIhXrNooJBl0EhwcxUWHUYvznug=
X-Gm-Gg: AZFdTZd7kHPRyoCeMKxkkm2zvUvECdEQbnO2+FeK0s8TiT834YjUYIuZjGvGDGerm7J
	Lgg61iCk0eda07dOS5Ge7OThxhKiM5gGGY2qYRsmY9OvlbioHlawwMMWRIJYrrVbKiXsaHGa2P+
	K4rbwaStqPv1VWiKoGUj9HwGkfWZkkbu02mjjpFW/HnaxrLp+O2F02qgROZqb7vqBxjzFpcTTUH
	CivJVh9M/8LjtubJHMP0/VMSTwrqhA0cGnvBDyREOc6SMQS7VAokxMcA+v1MfN3vCdIZHFL2coy
	dNBCvG3LcIDUAyl7CxZ/dNZzju8Vz1GMJLKFTxfLek770Prhgu2LNZkhyFpa81cZcToaIRe9Kll
	eY+A6wlgmnbwoytgrWq4FzELEO+mYRe0R1u2iq2GoRx4217gX9ltSp3Yr9bKp5sdCHQMQvYa8qZ
	dhctlHuZnXYazmqcIZuFtJu60Ntm8us9p4YWDJ9IIGoKqQ19FZ2tr9E8VUfP+Tmy7xt0WfhdwXE
	l/ePKDSfR8cZpprcHU9zAgqNoPr6+dZR4v5r3bzpCmeIgkKasVQpGxhHMo+vIJUuxHMGoN0w+cn
	d1s5ID9sWbzMpcKOxCxPBVKBh/3iTFbZ4K13AZe2kt4DJnE5oymFbMBX1vpZ8rd8trzh/8mRDSF
	F/GlUVcp5DdZr7VKILQM=
X-Received: by 2002:a05:693c:2293:b0:376:37a2:87f3 with SMTP id 5a478bee46e88-38b277d405fmr10907476eec.31.1798094019015;
        Wed, 23 Dec 2026 22:33:39 -0800 (PST)
Received: from vps-3062.localdomain ([103.72.56.236])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm50851489eec.26.2026.12.23.22.33.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:33:38 -0800 (PST)
From: Quynh Anh <quynhanhhh75@gmail.com>
To: netdev@vger.kernel.org
Cc: janislacis06@gmail.com,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mst@redhat.com,
	jasowang@redhat.com,
	xuanzhuo@linux.alibaba.com,
	eperezma@redhat.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	gregkh@linuxfoundation.org
Subject: Re: [PATCH net 2/2] virtio_net: whitelist the vq index in device-stats reply records
Date: Thu, 24 Dec 2026 13:33:32 +0700
Message-Id: <20261224063332.369696-1-quynhanhhh75@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <1386b2c790650136ff995bccb2d2ef49970d6d6e.1798075773.git.quynhanhhh75@gmail.com>
References: <20261223083546.248970-1-quynhanhhh75@gmail.com> <861d40964ccb42293ddbb2e2396cd011e311652d.1798075773.git.quynhanhhh75@gmail.com> <1386b2c790650136ff995bccb2d2ef49970d6d6e.1798075773.git.quynhanhhh75@gmail.com>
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

Hi Janis,

I checked. The series you linked ([PATCH net v3 0/4] virtio_net: fix
out-of-bounds accesses and a heap info leak via the device stats reply,
Lianjie Wang, Nov 16 2026) already covers everything this series fixes:

  - the unvalidated vq_index OOB write is its 1/4 (including the
    per-queue netlink variant, which mine did not cover),
  - the size == 0 infinite parse loop and the reply-buffer info leak are
    its 2/4 (kzalloc),
  - the reads past the reply buffer are its 3/4.

That series was applied to net-next main on Nov 19 2026 (patchwork-bot
notification in the thread), so this series is a duplicate. Please drop
it. Sorry for the noise.

Your comment-style point is noted as well.

I am boot-testing the applied series with a reproducer and will follow
up on that thread with the results and a Tested-by.

Thanks,
Quynh Anh
