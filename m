Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246172;
	b=BGlhDKOYfNpubVXHjsKN02W6KI4AOQfMGltD4XIj8NNvGqAcN64w5zn4EerlB27bo/Yf
	 fQqUofNtJUz3/Qdu06SklCd0ENJVgYu7ukogd6fxKqmtrVpElaJK2A5eg2VK5Ry0Rw1nI
	 aL7IygR03XdR0tcV1qVbpHHVDPApPSMdIOC8ATeTWnaMvCnlu8QNS5MNbVDwPzob4RYYt
	 jYKbAgeC7hu1hgZa3+WURE4uyvuVtuCnSsnd7s0tmAn3u/SLAhrO1gXhK4AIuK85pfecu
	 erH5jtgIIFEtmn04f8QUXH1n+CH3TdG6N18EWspU7TKBpKovM1KyV9QKaAARTYAI8wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kLdI9so8tyYEak6MF+5m4+WktZcd3NBCTdBeDFKPSGc=;
	b=Q9WoJk9cZA339zRsmF0YzwAc4bZzT46TUjB7eFzrl5ZWuOQXd4k7SpDJDm2iwHRyvZ3d
	 Y4JS1FrsudF+X2bpJHhiQJcmNNU0ObHCFkgNOtu+d+SJEPQMMTZUEN02IaIkI0XT9HKXE
	 qxZ8dIAFfIMmHzbibpL7jjSLJtXE/HsmJxf6nKK1mdK4EgpO9Dhrgi17jIA6gGbtR0F2i
	 Un4l7aX8S76p1y2EM2HZC7XmVz0g1d70SrLjH7a9H1YSu/8awINXxIRfwy99rRUaf8EeD
	 WQdmwxVGSwMiS5SKmDKgpMAZYI4EVpjvO/bvlaKryzOt7VaIkuR9SCaRTmDN8nk+RTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azsuuOpa;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A32FF606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:02:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A32FF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azsuuOpa
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b546061d58so170412c88.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:02:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797246171; x=1797850971; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kLdI9so8tyYEak6MF+5m4+WktZcd3NBCTdBeDFKPSGc=;
        b=azsuuOpa/YvanaoaApQb9DLirkJSSN5GW8PzSt2s9UEdrsJs36xHpwvqeZjd9/EKKC
         MISVkWjlZhT/2VwiBkpEMVbxknZQyh+UlYeYaDnEaDHaSohWHL3HztDj7Ojs5bE300rO
         PquVohjc3B8w6T43/+tEACVMw6xTAyPaEjjQ2xdWuuLmYqJTem6fE7kb/8kZovGDAXWe
         6+sihHQh1u1J8iK4KTnvGMNiUAQAL2YoeQ+TxBTfkDuZoT02eurTpvU2udRvOmjwcbG4
         6DRs0RircO3peeNvTM6x6xYva4vjM5lto7riVvPJyBiRgzkDmlr4Tpu+S8D3ynWCyiGI
         FYgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246171; x=1797850971;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kLdI9so8tyYEak6MF+5m4+WktZcd3NBCTdBeDFKPSGc=;
        b=o4omWmnnNjOEh1Kj/tnRJK8NfF7mjsYDcrH++th4oH5aVJ/suEZ+l5p3L2R5FrosGW
         AHC/sGGjdT6/BgAvTovvCyM5+yocXuX30nBRsoY4x/A/YWrLbnLVpnjHliPKmTt1JfGV
         ik4QqIoZIX8bFeV2CYe8VveDt9rc0XseckTsOk+evwed0Wf9qGrFU3kfuNZjBd9Uc1Oq
         +RTdkIrRdSvnlvNFEnD6TE9msaXWGQ2VB3zXjr2gQUlkuSOe23u5DxOamRfqFgSDa/ee
         862ttkfCwRElzkdmUhGFGoQXpHFOdbL0Nw6VCfQ6NUQ8gJvc7cimlO/jDnfEB0z6ozI1
         gyww==
X-Gm-Message-State: APuU4Z++4uCra/BhiXdOvBF6SBxOJyaMZqldHcuMy6dgfBJWyCy2V2VG
	iwcIHtwwWAqO1hWkEX5aACtvnitretemp3SMyr50GfZ6fUKDLK3PgdE/
X-Gm-Gg: AZFdTZcBN3YNOe9zaLXw7keILAN3bYlT4zEkxeKSThRrR7Fhrq8eaYuBy5h3rIl9oE/
	GUtexIjSNG4HAuoEOD3ldhyJiD1NWGzz6uj+WNwuXNWn4krDJ6fZLsiuUM5APbZbig+VOJHapqI
	ctU06k/eU4w74SKXP7bi6UFVeiWLAUJ9g1MxUVEIHdDCOKfE1vuVHH/BUtqpzH5kxV+G9zJDpT2
	L9PsbBe3aX1JUav5+c/tvQidL6uEPMXwb/eBrjG5TTiIBGaSsEefvxdnf8VGJECqvv57ASYQre+
	wiiIP048kQ3nOsBd4nLu3upV+5KBF8bwgcfaA2gp9+lI+7fAN1LdEbexydamxHHD1QmNlfCzkUi
	poCoel0gQ2v8TvIVLwlV5KKl1hSIwixjWwk0Q9TeqUmecwmZ+gmtNGYzf6vweZB9ApDeEw5BAvr
	lf/+YtXtKie0JsZ6CKKjfvsYtBSQPO9PiiBfcotNnl52b1vCyPVzotAj//6kYuPm8B4xBMJDMjF
	vGejeLckzFB4YeYCSAAGCvvQjC4PMmIZT7/5MIf9VlC/P0HP35je1mKMkaKFIy9wxy3MlPeXqAj
	gWXPfuZ/EiQY+nLfukxqgdddE9f1lGnoQpfXu9oVuoscOwWdQr8oXNRb2JVlamAHTyCBJsA=
X-Received: by 2002:a05:7022:b15f:20b0:1b6:19f9:2320 with SMTP id a92af1059eb24-1b62518d2e5mr4609246c88.10.1797246170532;
        Mon, 14 Dec 2026 03:02:50 -0800 (PST)
Received: from mariano-dell.lan ([2803:9810:8266:bb08:e3fb:17cb:cda0:56fa])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm20951997c88.15.2026.12.14.03.02.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:02:49 -0800 (PST)
Sender: Mariano Baragiola <mariano.ignacio.baragiola@gmail.com>
From: Mariano Baragiola <mbaragiola@linux.com>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	hangbin.liu@linux.dev,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Subject: Re: [PATCH net-next v3] selftests: net: hsr: reject duplicate ping replies
Date: Mon, 14 Dec 2026 08:02:45 -0300
Message-ID: <20261214110245.2064587-1-mbaragiola@linux.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <2ebac2a3-df09-44b5-bf35-6820e383384a@kernel.org>
References: <20261210101706.2637760-1-mbaragiola@linux.com> <2ebac2a3-df09-44b5-bf35-6820e383384a@kernel.org>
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

Hi Matt, Sebastian,

Thanks for pointing this out.

I checked the NIPA manifests and the net/hsr history for the three failing
branches (results 952908, 953088, and 953449). None included Sebastian's
PTP v15 series, so that series did not cause these failures.

All three debug failures reported one duplicate with no packet loss and
passed on retry. The corresponding non-debug runs passed too. V3 only
makes ping summaries with duplicates fail; it does not change forwarding.

The current wait can finish when the node tables are empty or unavailable,
and it proceeds after its timeout. That is a real test bug, but the logs do
not prove that it caused the duplicates. Result 953809 also printed
unresolved entries and later passed.

I will hold v4 while I reproduce this with an equivalent debug kernel and
capture the node tables immediately before the long pings and on failure.

Thanks,
Mariano
