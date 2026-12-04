Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796423501;
	b=Phr2RNmFHjGtZHuPYoOUo7OyvpG7aeBdElvT0hullPq3GvzuicDHPD6rUJbPVrC0oBS7
	 1VIQZuXTMHI18TazyV2J9a0qnFW3O5Q3EiqsP4GLiTrfvBnEb0RFarFpC/INYNRxSSd0S
	 j0KN83aDa6hZOZ555KjN8sQgBEpysbqWMwDRPZe0wlzLCIewiGMnDS3wTlTLlQ8nEKhkG
	 5ZSuYQdu2AWtEebg7W95LSdDpTdyXDWp9VbVduO/xwatgVwuWzZaQsfKh67tTtnMRFXNv
	 rI+Qd87XF9bTBFMctHS/Htu1zttATTD4ZMmc+j/UdmuYt0fOcLGV7f9YAfFfq7lHAGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eCpsVY9Gj0YHemyJX63ey+vDBuLVt66RNXQW3GBOHxc=;
	b=QCzF7yx+NNR1YVmvU0Bo6LC8czZ77Pa84Gv4s170k+aWsowTNA+HaMGscm07QReZ5Z57
	 I4en52teo5nlR8I2yjzLS743UdV3kQ6EQEHUHQiqhA2gd56Rey6inX8EGl8/oJFfbN3/l
	 yrbzFLJhkZLMXOssS28E/XSxJS1UGtCEaBjQILRyXgJLLsteAlaYQRyIyhNH5m06ig54j
	 1CQnFPKut+iqTP4krBzhT7FgOmgnTNYnsQLWmOqvUhUKmDcnbFegHPq8/NkH3xlwZa+KW
	 Rtp/RyruV1ugs4h+MqA8pibcGm+M3coTFIRhMxyvscoXo0qVq+pFzIeYR/Z5+qq4+NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aePYCyDF;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5394E606A32D
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 22:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5394E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aePYCyDF
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c52640e8b95so173895266b.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 14:31:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796423500; x=1797028300; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eCpsVY9Gj0YHemyJX63ey+vDBuLVt66RNXQW3GBOHxc=;
        b=aePYCyDFlP/yRx+QWRnvWbho9gykysBxpVML2SkqCFNVn7PVaaJSTe0VhLBAhnWN5I
         KYNlaz1z6bW02yGc+0Kwk06/aEraoK7Qiwdm+sXZYks6pB2+46KbCgYzK5Mhpeu+vVwm
         dnNNSECqPr95lca1kDMPZmtqMkOcyon8cxZuvwWb8rhBC2XEdTSUcj8YLcNrKhfuanPe
         k35nFpSplBrF6cpg09pEEICo9ouwjvrJ//vs86u1cvXHZF6tXcbpSV7pQLrhWe2eWvFk
         M84XgoV9/Tn7k5Jgy07eQPg2D1aDhrS2pimfrr5D9j6UHZSKhRw1sAao3rqfDQPZuJdG
         BBJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423500; x=1797028300;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eCpsVY9Gj0YHemyJX63ey+vDBuLVt66RNXQW3GBOHxc=;
        b=DOb7eD6P69BBlZ6WjJ2rFz73F+liBz50CfzKdkU9wizS3c+QIrX2Avplxx4TxdGZrj
         P9yH+6s1rZ2Mwm265Een7amECJjfDI5aePyckXR4FmR60yvPp/I7u8qjftphuuKhCnEd
         ZKD8oSZRFzoCktn/iHF0FcLaakkLn1hnMorVsL8XVnaiJXQ16IRqUXincx+xhLnmHBfl
         B1Jie+zVVwxA8NejzukDyqtZeFiN+dfO943J5N47Rd3H7TZ3GkPOWZmncQvdLlqtjqjt
         PkvNKMF2+OL1v085B7X+kOB4tSzY7plRsECsPfRqV/2NDjXdfZVqUPYprr6XLvSH7Vpj
         tOOg==
X-Gm-Message-State: APuU4Z+0dLXjMBb1iDmp1ialD9Dz/XKMKSLHhpDvxBgQGNqL24CpeSF8
	91aQWu5hXoWg2/JeDOF79/2Wd872YKV8OG2a1Wf5ooHtObxVgLag5wSLGGjy3gciOQ==
X-Gm-Gg: AZFdTZcVgK/HfCaVf8GTlg3/y+ym+RdMeQg6mfvrff+dU4/MCxlnG/XYWwWrlgT63Gt
	LsPicVg4HSiRBYw5zieHp7nVJYlDlTFGkWLEovU1HsD88ecP9vIyyIBwbhd/Dv/6laGkzqzA6fT
	MWg2DhCPQLm2Ps8F1e9LKeDQ3h3s00Yqv0meUQRLh72YojGcU8ajgcX0TkD1Iq5IKqExbKzfpRK
	mA+FfRsO03I1JcJvRCe5+97+aIYhIrpmdyEYBn3jPzzts3Tz+AuNEmwq6dA/3GWCrr1Offs2gyH
	/Tdvuq/6N9XHaDRkOIg0Fdp6t78G02NvnoHgmHN5HzSD1gGLqaGKP/ThNYSJSLQxycBlmZU4DnL
	M7RGyXDJ0hJPNHzRlWjBMPiMGjMWhPyh5rEu+31KlAZctMiUE02P7HkHe7GEaXAqeRWMcR4JMOH
	7w4CepliMnX2aLAsGoyaGEN2yAYce9qEXe1cbaVEvHFcXjNrBhY6SWcFSMVGhOdoRvU7qLHSqQF
	9z/Vx9MYMIfjBZXGffoNK+rw495AJpb17No9OXxtbRr3mgdomIU0QEJnH2h3PV5KdMNH4okgagp
	Q/3KM1iVqEL/Ug9OgKqn6nxCIhYEjTzDzLi88JQJdCXiHY5OkjgpNnm60BK+3CLKXRwoIhATyaD
	8b43AiPeoB28xtRVHg4kkyi7uO+RM20ng42PMCzeQoYXpT61KOWq9XCPm9AyBZbzrO/LcAm9Z71
	qsm8LKSCzpY9ekN+BZtaJH/mt1jDLJRV36jbLesjVaWxyxJctkvobUdaNx+9IMTxoaGYXjQB6tL
	uUSWCReBZv4HQ46pfuOHwAfr0S+OrJk0ewHU1uhttleMlRLom7mXVnQkRVECDnE9bElcWOZngJ8
	Homea6XBO7I1pHXNbTg36MHx0zLYIzQ+h/flA59iQw==
X-Received: by 2002:a17:907:8e08:b0:c52:7182:a6ed with SMTP id a640c23a62f3a-c527182a749mr169710866b.30.1796423499662;
        Fri, 04 Dec 2026 14:31:39 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513dea.dip0.t-ipconnect.de. [217.81.61.234])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64b13esm173241766b.78.2026.12.04.14.31.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:31:39 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: pabeni@redhat.com,
	andrew@lunn.ch,
	olteanv@gmail.com
Cc: netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	willemb@google.com,
	horms@kernel.org,
	alvin.sipraga@analog.com
Subject: Re: [PATCH net] net: dsa: do not run queued FDB events after the port left the bridge
Date: Fri,  4 Dec 2026 23:31:40 +0100
Message-ID: <20261204223140.223868-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <dfe749f5-83de-4802-bcff-7517ea6b7283@redhat.com>
References: <20261121185821.1471559-1-julius@bairaktaris.de> <dfe749f5-83de-4802-bcff-7517ea6b7283@redhat.com>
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

On 11/30/26 13:05, Paolo Abeni wrote:
> It's totally unclear to me in-flight notifications can't acquire a
> reference to the bridge.

They cannot. The refcount is only raised in dsa_port_bridge_create(),
under RTNL, which dsa_port_bridge_destroy() holds too, so no join picks
up the bridge while it is torn down. The notifiers and taggers only read
dp->bridge, inside RCU read sections: after the pointer is cleared,
synchronize_net() waits for them and the flush waits for the work they
queued. A work item that runs later reads NULL and drops its event.

v3 says this in the message of 1/3:
https://lore.kernel.org/all/20261204222045.214014-2-julius@bairaktaris.de/

Julius
