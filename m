Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709694;
	b=oVZQTyrL/GKoSPaPkmtRT+VPkzD7QicbMeMe0l2KXCDNRsotucyEL+rd37gQ+KeqS7vI
	 umuUEO2HmH+yGbd0uRwEhKoG5r9alJ0JHR1Tva044vCHFXQfOB+9Y7Db/DdoINU9nbE5a
	 b7mmkJ4PwTUdSwyrNMDNzxQU8bsIsROkpz5uVB6kYTxRLLdSA4xWFVbjT/CJqWVq/Wi8k
	 izWUvMnaL7lihSd4DgWAiKvMcFEPB1Up44oaKU0VxgIu9MKCkskcKKP/5edJm/tgLj8iI
	 7dRumdVLL91tPbOdW0TJSU/LQNC6uSxp7C6fKiZoMqM5EvL8sy4S7RZERHOwWR4mEFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O/0ReivVmpuM6g4F9yb4qHYYemej6VYM3Nbnzev4Smo=;
	b=ZIJh6fk90pC3UGcOyoXgefN+kgQC4mTgm4IbHOJSKhybsAGyN3BM2VTWWm3aRfbapjzb
	 v/6Ram4tVK6ARShOtCcyDZ10H5zmbyeKHt5VvaTlyy3ZDOb5mkvSpAnysKKjeiCG2S5Z6
	 d0L4DowMKYWipV+3syc/kLJ+IgszMrEalJTGwMaVjfSiZgzx+qJ13O8o5lnU3gq2htdWP
	 CQqCzS+pmwownfoVsIGqk1AtZvahcQE+kUSqRLdIc0eU7YIDOO8+/dIFGpzrZvYman5fL
	 VNm1NO5TQn+UTWlFADCGdVCDkL5Pdgg9vRnOKZya5cawgIc03zDF36XeTXycSaOZq1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJkbLYS8;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6165D606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6165D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJkbLYS8
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38abd922fc3so12574716eec.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 01:34:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798709693; x=1799314493; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O/0ReivVmpuM6g4F9yb4qHYYemej6VYM3Nbnzev4Smo=;
        b=dJkbLYS8DZPNwB5xoKm9ttUsvMJxxUXkdiMWYKmAYA3B+/TcWvEahkw5wdyE/vCuJl
         HLN8MDSOswkYuyfXBz9oP9ePjCAVknYbQeu/5sERXPrp+c3xWb3TAKQn7PClwcT+azgN
         /ZaJrhv93Ec+QgPVq7fM1toHqUmhlunT/DXFG+zW/GScc5LaIWI0VO5T2W48eFx5wnBD
         9r/POmBz5HKN6O3H65EaMoMR0hw7ecG+Bn2O2VH13bQx7D2Te/T0u8vNjvsyC5EpZxxZ
         uoPlEQc5/o6KY5sZfZltoimRp3eFxHmdIaJ1Oi42ZX9yADHFnoUBk4DTW9gd28P31Qc3
         fmGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709693; x=1799314493;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O/0ReivVmpuM6g4F9yb4qHYYemej6VYM3Nbnzev4Smo=;
        b=UuG+ZfE5/M8flWjlC9S3RQM37y/X4CIVDAq2vqgosCSGQc0Vzk2jNeVhyIB4U+7LoT
         qJ0X+fWLm7ubmLfhZpKhCw1syUFk9SvO+FOJ6DqPbrZiR4GE5UcL1Yjkc6mTXEjedhAL
         84nHSA1DMuwSOs6vnJpNf3Me04qDigr3evx6eYw9vLK8tTXCoZcmuiigoA6EWl1FJzQf
         uA9SjTWnWsdbKa2s5OBmjm9HufQtpuGg7FVS8xaH5BIIzuk+VWk3s29RMH6pgr0ECBSv
         fGJlS7LuG83poHX99lb5GdrV+b7TSaUkiMsKrpX8yXCdD3wdWtZkBqhec8JVU7ADCyrh
         xDIw==
X-Forwarded-Encrypted: i=1; AL+hErHE9Ooo3E95Ai1w5KhzSRjL4qN/01qFNASkrSdcKOnam6ioKlODdMJYIkiYBnVgUnFMXqgZNgI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdKTm87X1DylR0sl6g6qudxYDqdTihrAdOKW8TihWXmvE2tDUF
	lE51q7rELMzyGCMiZi/qAHKPk9WkUgiiGaSGGCCAuRV1SiuQEIGreUQK
X-Gm-Gg: AZFdTZfsNB2oERDJqK20+XoTpNGQFR3oQI7CxD40BT9ny4Sp78Uxz4BhGi1kEVAgO3w
	gWMsU38fyfCO1t9FvndvPo8sG/JuCpYW+kNVGT/snaVrJ90Vhwi8Kp7ZvG3AJmcPuXlCEFXRK5p
	KmTVFEnYRNu8Tq1rc9oWlRaxd7oPieW4+8XncylQVw37OmyJEOU+6sjjQgx1tTVXAlWXMthuref
	027J8/uoUuE8HCK+AjuoZepUhxRMb6EH4wkY0uLw/csSu0BDxJr9VZpFoh9qT/41qmgOEjRvRDO
	yTOfQqXwHHFRLuAji7A/rDADOmEtcnGKW+NNkVTUupaS5uqmm3xvK9zsixQrQR/7hB/c2c8+xN2
	+HB6xvUNnGLecZ/L3DBImy5Hag1w9MU3qKFqXRTnad7Ue9ustDYiQmIWLHmxO5/iehXfNJHDeu9
	kfl+BNU8HFXgnxpId17VLIZ+1bhQPn4Dh0g5TnFThZZgLy74/B4pZ2NIlMxrUqlfcN8+UaY/mtt
	nrV9zG+pMfaSr+1K6dqKRZlrCbE8GdMQ7fevfvNhp5wgSXmy+hCnmBhKbd2rDe7Kj+rtfMs+4M4
	8DlzVMIa/q+eJksvUe1IzqicTABOsdP6f2XcEFTwfA/Lo992FlbiCKBdFqRSi4YuGQ==
X-Received: by 2002:a05:7301:9c87:b0:38a:c7c7:8f5b with SMTP id 5a478bee46e88-38b27880cfbmr38395804eec.12.1798709693398;
        Thu, 31 Dec 2026 01:34:53 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm68805737eec.27.2026.12.31.01.34.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:34:52 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: willemb@google.com
Cc: Vineet Thakran <vineet789thakran@gmail.com>,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org
Subject: Re: [PATCH net 3/3] packet: fix VLAN TCI extraction on SOCK_DGRAM
Date: Thu, 31 Dec 2026 09:34:29 +0000
Message-ID: <20261231093429.197111-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229164035.659440-4-willemb@google.com>
References: <20261229164035.659440-1-willemb@google.com> <20261229164035.659440-4-willemb@google.com>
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

Hi Willem,

I tested this on net (32e1a4804), arm64 under QEMU with KASAN and
PROVE_LOCKING, comparing the base kernel with patches 1-3 applied. Each
case was read through PACKET_AUXDATA, TPACKET_V2 and TPACKET_V3, and all
three agreed.

                                   before            after
  tun, transmit, proto 0x8100      valid, 0xa1b2     not valid
  rndis_host, transmit, VID 100    valid, 0x0000     valid, 0x0064
  veth, TCI truncated              valid, 0x0000     not valid
  veth, VID 100                    valid, 0x0064     valid, 0x0064
  vlan device, VID 100             valid, 0x0064     valid, 0x0064

0xa1b2 is the first two payload bytes. rndis_host was run against an
RNDIS gadget on dummy_hcd. No KASAN or lockdep reports.

The cause matches your description: the old test on min_header_len and
hard_header_len reads at offset 0 on tun, gives up on rndis_host (which
adds to hard_header_len), and every failure returns 0 while the callers
still set TP_STATUS_VLAN_VALID.

Non-blocking:

- Changelog: "This not a sound predictor" -> "This is not".
- One added line in packet_recvmsg() is 90 columns.
- On tun, the receive side still reports TCI 0xa1b2 for the same bytes,
  because __netif_receive_skb_core() untags before the taps run, while
  transmit capture now reports no tag. That is outside this patch, I
  mention it only in case the difference is not intended.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet
