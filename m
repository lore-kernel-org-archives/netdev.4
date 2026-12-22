Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976432;
	b=lqQ1MQ5UwqzoS6q++DuWGVU43Z3YsJQ+aRdjd9ohxlrzW6qhxHz/DqV2QXObPOhbfQ4x
	 jfSeRNgEFYBJxiWt39d5pcQhFgAB/h+MGgG5hW1U9Sgyr7OWdTscKUt1SNQ4zvthQvCz1
	 ny5p5xmVidQ2kreH5DLbTXxoBIAvBSa5GKxAJtJslHqB2BJ7FHXrqgfW67OaVkRWU8ewM
	 MtYW9YXD0PaLBVBgr68NY6gNZnTprQagnhpFCTW5dtXmrpNj2EG7iZpwDY5/I1gyXyTwQ
	 lxulYUk5XbxcV7GjTBmi1ufxWJPi2pv0Fem+/slKau9gmirt5lKfOnpWZPlva9plUPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PhVw2KPl4fp5JfbSdqPLc4FiGwvoObFrfr/ovwl8ZtU=;
	b=niQdD+SaTki0TjF5I6h3lJ7o5IMIAsc9EcqJycuTPaxrEq3Hr3VKraWO4SquVPG2nWr4
	 fjdxPYduyUKiKVbERxnmx/L/VwIYdOMU1rn0kiRI7t+KE5k5777CtPz6UdnAgxJ0tC2Ut
	 aX0RVrcHIMu2lSkU3N7ZuUlEwCwxGAhGA6CaD7E1DS692n1lIYBvWdy1z8D/JBMUzzaDB
	 +SDsWqYtXB2l5h6v9cLvX+q2k5LKE26g7jtEHgWezBoH+BDKS7u1G4fEBh21XEvmikMN6
	 5vip/Q8OVejN9Cca+0EiyUqEFSy2aHDxLCU+g5JHKZHn6lECBkLpbqKTvlAii94jeTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ULU3w3gD;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 718E7606A336
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 21:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 718E7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ULU3w3gD
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efa69d4cc1so860661f8f.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 13:53:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797976431; x=1798581231; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PhVw2KPl4fp5JfbSdqPLc4FiGwvoObFrfr/ovwl8ZtU=;
        b=ULU3w3gDHtTS3PFisAqAEJkauZf65pVQP1kjarSYf3bSHMhjhfDDbKztA+RPXU8DNh
         +KLVISSMvxZKCY4AsRl+urmuPDJdGzUhUj8QTtpqH9E/GULHB/B1AEztLc72CnkUz6q0
         D4PC6X7xft0mqNZ0ACo9Tp6aI1zcZnHnjCSenADmClUNR/0nhMIeWg6FIb1Zn6r7IZ1s
         6yq3mvVjPDrY/L/H72y3DSQ2d8fh/V5YRg4O3W/1L7vfKON8pipKqa+TIbFFYaP7lrt6
         Q7HRamEiyj5EieyXoRexS/Gh4WHNtyWNIWBOck7Vv6accIqx5aFDKXqLgbkiuBLfNpYD
         j4Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976431; x=1798581231;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PhVw2KPl4fp5JfbSdqPLc4FiGwvoObFrfr/ovwl8ZtU=;
        b=KQX/g2VzKGcUV2l2/5U4Nn0SNdq8zkVswuKqmDQXlGgnw3xQT9pF6xgZpvCz/zYYjk
         SozU8z2OIFLBoEAHvfyDwxEyRwN+VXjTuvvQdnSYtxztIFLzl3WAhok73k8MA5QYVwHY
         AOuZxYfucT+lOR9UsEw3/9BVBLwcuq92BLugp9ZVZ1qwxfjcjpx6qFWoOsL/NXSgQQcX
         /U2sfnYdeLl9VvdDbCwyhjyzAk33eT6u2y/gwCg20v87A7+gknnzaTCu1nYlxrDPVBH5
         oaIL3kcbtS0H30xhgbAKS74siRlwk+6l06jkejxPtRM2uBPzsLU8WkfZI6Lu6FdR3IWQ
         Ftng==
X-Forwarded-Encrypted: i=1; AL+hErE7TdeBTNWyxkDaNS3nR02NAqyk6+CwnvqdfAYNHtuL+irBzyJlw4B5b/AtavXeMcIQ3MxniFA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiRa06WIULoFbqJfDBZ/kSZAjo2N2l31EKiSJY2ipPiPwMdfHS
	XFl2yA0lqOwtX0O664gTSv3f1kkeTviwEcMkNIb51FQU+UJxbmIZju8M
X-Gm-Gg: AZFdTZeVE4uf15nUB87r1MdMvM4vYTF5j+yMu4d89tBeBAWw7eJtJJHHgWLysCq/Iw5
	dp52kdh6+P5vPhXPRxbeJZv1gAxhdYsEUM0Bku5FA1yZzODw9MCYDtFUbRzDXApadJ+sOm3CnJb
	mP5m64dvRDWriAM/V5U5LpkwN0SYJTC1x5Q5Z8w6kt//Ug7EE3L2ijWrDhCltTD6FF5SpPQI86f
	59hkDFfsfzHCNu0JcMPADZTcr37PKLiT6wrO8/EC8zFgxLeNwuBpUcn3AalSnRuydUXGDyuEEXo
	AGyMNKsXXoIzCdGLhV+LLMn4b5zkR1L9adbfJON9K+Qh8WUYsEzeyhhopjjG9zAUHTR2bxZYRIr
	z3+wZCoonc6u9hY5PqPtzl+/iOl/DBUidjeEZMIj8E8X7LACHhpMt63n9JXWfQRMb1NWWItD7XK
	+ZHNRRbKjnRfnGbM5NmCso95Z+XHkOWSrkdEuSnw7AS3dy7KNyjclcHRJHOCN+ki/JG0TaIBnOo
	iG8ykP4X9Zh3eZRy7i7pYK13u9u3Cqv23cFsHzlomDiTTu7RKCTrROGpujMvOefcKmbaDIaiC/I
	ePSdHsXuHblvbC3ZHRretnvmqXjIGX5xrvvF914Phifh7GKlRvoY0VQK4CYqZ5NNe/hVPZfbfSx
	EH/xb
X-Received: by 2002:a05:6000:4702:b0:4e8:eba7:5058 with SMTP id ffacd0b85a97d-4eff7a218d2mr8772021f8f.9.1797976430585;
        Tue, 22 Dec 2026 13:53:50 -0800 (PST)
Received: from pumpkin (host-92-21-235-9.as13285.net. [92.21.235.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm19327475f8f.25.2026.12.22.13.53.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:53:50 -0800 (PST)
Date: Tue, 22 Dec 2026 21:53:48 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Jack Wang <163wangjack@gmail.com>, netdev@vger.kernel.org, Andy
 Shevchenko <andriy.shevchenko@linux.intel.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, Elena
 Salomatkina <esalomatkina@ispras.ru>, Simon Horman <horms@kernel.org>,
 Jesus Sanchez-Palencia <jesus.sanchez-palencia@intel.com>, Jamal Hadi Salim
 <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
 linux-kernel@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>, Victor
 Nogueira <victor@mojatatu.com>, Vinicius Costa Gomes
 <vinicius.gomes@intel.com>
Subject: Re: [PATCH net v6 0/2] net/sched: cbs: fix 32-bit rate conversions
 and slope tearing
Message-ID: <20261222215348.740ffaed@pumpkin>
In-Reply-To: <20261222125056.04d147c0@kernel.org>
References: <20261209121301.66308-1-163wangjack@gmail.com>
	<20261222125056.04d147c0@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 22 Dec 2026 12:50:56 -0800
Jakub Kicinski <kuba@kernel.org> wrote:

> On Wed,  9 Dec 2026 20:12:59 +0800 Jack Wang wrote:
> > This series fixes two 32-bit issues in sch_cbs, found by manual code
> > inspection:
> > 
> > 1. Perform BYTES_PER_KBIT rate/slope conversions in signed 64-bit
> >    arithmetic to restore software CBS shaping on ILP32 kernels.
> > 2. Convert q->idleslope and q->sendslope to atomic64_t to prevent
> >    64-bit tearing between cbs_change() and cbs_dequeue_soft() on
> >    32-bit SMP kernels.  
> 
> Maybe others will disagree but the second patch does not feel
> worth applying to me.

Certainly using CAS for 64bit atomics is horridly expensive.
(without considering sparc-32).

I do wonder whether there is just an excess of precision
and there is no real requirement for 64bit values at all.

David
