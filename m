Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996808;
	b=xHzKaA5YcoiRF7GxO6mDEYwCvwJCYp2NLEcuYPy8O9vLCJxHkKtyzJeO8FojyfjyBU4h
	 kO357yrvV2wr0BizXkfBOSavRQ8wy3syMzedatKVscBcvdn0iLaNfBPRbn9QKKTKvfHhK
	 3DJZefYMQIK7vrH6pdRvHH71m/EKylK8S6ds85HdcXE5cKPD26grLZORBYkCfmzFqVPeH
	 bZFB/NNJymzLwqaFTekjZqnk7Mngd3HHi36foauflvsAt1sbLqA95mj3gr4JSnEpYSPQx
	 6sFcUYcrcWK/lTGa6lHN3q+03DbB8W7qfQpAiLgtT3j+GYbpczofMujWvlN40nQbPag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gtG+pmVxX507O2/KF9jovs1iL6BMM6gT0pXe+5/YdMc=;
	b=aI1TT7ke+pl6tOlUH98VfFO1c1JJsQalZ/x/xNfjifh2jJ2thKZIfi9KgsGOBSRgCU6W
	 efNMrjlqpvT394vTbxXqtfEZXWnj3Spa5NBnW9k+VJzUPO9UoH2Kl+Y/rGyWMfvwVFeH9
	 0Ij7n1OiRs9juOOBytLjZc/vecquzJCvpvq8v+XBe3yxaMjfdLVDNc6So71+byEcimbg6
	 loMLkU1kJcB1c/HrJXvfNPHaoWSO00Tuxr+BJnsCYAqlhXeLJvkOViweyc2JjNbmcsK7Q
	 JMtOp/TqQzoPXvIA/i/Rg5GXAmHssSNAegLbGAJ+e8IMz7grpHWARphPUbJzm6Ir7wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MBzt5env;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB691606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 13:46:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB691606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MBzt5env
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso1532137c88.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 05:46:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996807; x=1797601607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gtG+pmVxX507O2/KF9jovs1iL6BMM6gT0pXe+5/YdMc=;
        b=MBzt5envhYnGA5xh4+L41nxJlBF5oB5hckTnnnCxA6mJWCTmAN9Eg4sBJWsBWaNPYD
         dC5USAkDOj7BkogNtGeBeQjRtkzLFdtZ7P4cw7UIhQWOJJUPoNoBSiiUgz+Xg+/631AG
         trC42n1oTwUmBtXVqrXIUWMX92Dg8vs5gtvs7Bmn7B59KbYLgNNa8CSEJa/HKGD+VPVS
         3j7ZhBNJnoUrGO+vekoGuEaIBwDeZ/CdtQg2wI6sY6ZKClz92ddcYUWHrlvc6PSPcDoF
         Bn9xS2O/vRtk0BanEH9wmpMH952KJxi8op9cBimX2w/118C5lq5y9syjjkZYLe5DPfR9
         wHKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996807; x=1797601607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gtG+pmVxX507O2/KF9jovs1iL6BMM6gT0pXe+5/YdMc=;
        b=xc9cwgZzKGh/oxbViy14IgKchUU59USOiQOCBJhkLk2Twlh6dxsgVofehHZG+dJMo3
         rHwd1x32pAm4fqNcvUxm5A0KIFIJo7stiFNCnbLyf/3V7b6ItAeyNlyGQrBo5+UwHogW
         3RWNq8ilZdhOQr0VAr5gPRuBAU7LmhUDIFPp5/HFyuCJcps7iZv7m8KKT/DYnCPDe3ko
         AzMj1hkUFuH2u8PugUJnhPjxfQIInkVb1XMZU0nWvRDZAt4pVjuMuyTVNzP3GzKjza03
         V+fFBcGbbxw3cVxn8AyvW6rQVvEZLVKY/LlmvR7LDFu6MVLh8Li8gSkdgeYX5RKQryPy
         EouQ==
X-Gm-Message-State: APuU4Z89jJLk4ny2Ib/DD0QLhzBMS71KV+SecvbWylaSVAFaO9ck9haR
	lQbn7/9RZMDIKZNvuhzaR/W12uturJg9/isAoOJHanux0N68AZdgI7o2T7bLog4=
X-Gm-Gg: AZFdTZcxsf4v7xEK1LCPXJN5xWWcu67/pvKOL3MDEIoLlg1lDwDM6vzPAEYuwwiCAJm
	R1XxbMtgAg8/Z4vJEdU/LG78F36iW6uOUBCympB+YzSGmy2sIImxAkOTHvTD6YQz4daD4R/Y7UP
	IUHrsHCoctsWe7KNfXcw2ZvkHjM7qWXMjnK2NxeOhp+6tivNgb34pey/DijeKueMwcEyWwwB8Ye
	iO0Yskd4NyBljweWKRPejeZmSd00ZsMnmmUOQtRFMmf8/EBicIq3l7iZucpRghsV/v8jciLAqLH
	c0hiNRFP2uwI4CcjS0R475H+GC00BJqmtf5M+tm58exwaVYapu1/aSGfg0wgK8DWI6qGndYsTx1
	cIDwqZ9KIDgm9hJjoKzVDIAmx5ITd+rMq4qzm2S6XfrPYYqaZFhvuNJbmecxJv3wYXbv23Xbb+x
	jHdAzhox4DiLNBatiLpHhoo4HqGp+0vLu6LOOIXKBCJvqnEtlhNGnWEggg1hAcjdrlBOMm/DRI1
	Fkj9Gu59CVASCifyENOS1VAa6ZGJ26zzsnaq18giViqwBg1dfwJyJuToT2RjGwkt/6PDgdk8qmW
	BCjFXpY454xoBXI85IAqlE9E2Zrm/bvBsYJN64i+JCMYCTs0XekwEa/fXngBGayUdeosW5hxn7P
	IUfXkztpZPGEu
X-Received: by 2002:a05:701a:cc8b:20b0:1b5:f8d2:d2bc with SMTP id a92af1059eb24-1b614d7c902mr2440890c88.12.1796996806514;
        Fri, 11 Dec 2026 05:46:46 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c391sm5430439c88.14.2026.12.11.05.46.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:46:46 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	davem@davemloft.net,
	dsahern@kernel.org,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Subject: Re: [PATCH net] udp: clear stale IP options in __udp4_lib_err_encap()
Date: Fri, 11 Dec 2026 22:46:39 +0900
Message-ID: <20261211134640.3439545-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211115456.3306831-1-malhyuk97@gmail.com>
References: <20261211115456.3306831-1-malhyuk97@gmail.com>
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

Discovery: found during a source audit of the callers that hand a
stale IPCB(skb)->opt to __ip_options_echo(), after the recent
ipvs/nf_reject/lwt fixes in the same area, then confirmed at runtime.

Validation: triggered at runtime as an unprivileged user on v6.12.118
and 7.2-rc5 with KASAN:

  BUG: KASAN: stack-out-of-bounds in __ip_options_echo
  Write of size 255
   __ip_options_echo
   ip_cmsg_recv_offset
   ip_recv_error
   ping_recvmsg

and on a non-KASAN build as "stack-protector: Kernel stack is corrupted
in: ip_cmsg_recv_offset". It needs fou built in or loaded and ping
sockets allowed. No kernel modification or error injection was used.

Testing: the patch was tested against the reproducer on 7.2-rc5 with
KASAN: no report, and the error is still queued to the ping socket,
only without the IP_RETOPTS cmsg. I have not run the net selftests
yet.
