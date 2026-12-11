Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796988511;
	b=1n5b0TO8hJfQc11KeTmrisss0UPZEegwj1IY5UR65il0qxeFloEsZhLpl9UAJlb6VDcL
	 /I1nQv07+Qtyt939d4SwGamyeU8z8EnEhDrVtYsA76Sb7JUWgqVP4m3MfCjmQTjDU9Fkx
	 HQI29OzHIYTbc1Q+5uYPfGSQMU8Yvv/c44OnIzCf6vhB2TctnOKQ27KsGZK29CKiPxQq6
	 Jp6Cd8piaj+mEYUEVFiZuwEUQSiCCm8KKI1kie902uNYswjqdFk3AMoE5EclXPDCeC5Ln
	 trx9BLCudZpDQDWXofLNq+XG8lkuuh3hkFUb74IMIrjd3Hoa1ktIfvxIuXjB2YBjRIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988511;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:In-Reply-To:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Cc:Message-ID:
	 References:X-SimpleLogin-Type:X-SimpleLogin-EmailLog-ID:
	 X-SimpleLogin-Want-Signing;
	bh=tHK18VAsGHa6BzM+lg9R7v4grPC3KDTM/b3kEh349+Y=;
	b=376ZchSj/vP+X3QX/+a42VEIpsk0JH76jbTbQ8oCyLMsGDy2hQGzVmQVof45jlCK30OK
	 jsg6lTD313AvxlkdDDrXrlto5dyBvLiUZq/NCBoj2ZIisjI6i4zGCP5Rlt9DA/pUhM3M/
	 1/Y1fOYdzFvdf26jw+lnZknmg8bvvogBUiz05eBQMZbhQ8gZ47bB8ABuBH23HwETcYajn
	 /aL0XlVeXHKsqK+yn9PX7LmMdLAONA6SAnsypuqoMZjeBAo6BTaVaMndVWMyaf2rdrs58
	 UeVG0kK99oLV3RPQ2LdAN4UYUygOrFkVurmIwmXHkX28fXSM55VJzY9qmcnBelFDo6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eldare.de;
	spf=pass smtp.mailfrom=eldare.de;
	dkim=pass header.d=eldare.de header.i=@eldare.de header.a=rsa-sha256 header.s=dkim header.b=GfFbsc1P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.169
Received: from mail-200169.simplelogin.co (mail-200169.simplelogin.co [176.119.200.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8BB7606A325
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:28:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8BB7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=eldare.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eldare.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=eldare.de header.i=@eldare.de header.a=rsa-sha256 header.s=dkim header.b=GfFbsc1P
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1796988509;
	cv=none; b=b/+x844SZzW8o/NlefpGMPW5NnYyjsJ2ZYi5BRUljtHgPlRZVYhm9lTypbgYFUCOSsGS0/UbHosFLd1lDTJJZdzF7vieeFG3X3j4RahPTvd54hjRd7Y0+BoUqDMEpqVnTRmwgpTCS8eNsN6LfEK6yWm27FM91h6LADlvYSadA6uBLOyjZbmrbdjmLjkbDWGlDqlXFK8QrmClWranVBkF7XyM44vcJ+3sTBEoNlL3g8pxOn0CJpXBekCDCeWH8JYpv8dfPBQRZ/9Iv3vdpq/8MosmIUI9wjGiB1Iqx18eU7MJAAa1XgbcPPF+xh2zt07/2fjfoEBvqOQ3yK90w6IX1A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1796988509; c=relaxed/simple;
	bh=tHK18VAsGHa6BzM+lg9R7v4grPC3KDTM/b3kEh349+Y=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=fpNoggi8CF+L7JMVoc+C7pJjLgpnRhw6NoAA9K8FggNDV/4NB7SvWFtEcjCdm+SL2EgstqSu1F7iP95p0wWeYboLT/sR1HJWK4COGz2dzcL9rIMycbKtDV6gi0hYwzjcyIKo5k+Q0NhL0MeOBdeh+4w0pu2f7R5wDHeKqNEgCUB6H0os//eWntDIo84HObuFvW+OvLwsE5QO4znDSJqtFcMAcal/ovxGkNQT0wMyF8NmgOXH7PDqpt07EuJg2YgodXuCbl9SAwe0CZIx6aMq9KtMBJ8ExIOl4SuR+xbAgE+N8EF1btthuK0ZaOdTwHYNoeXiibyv2Iqadwy1Ewbd7w==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eldare.de; s=dkim;
	t=1796988509;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tHK18VAsGHa6BzM+lg9R7v4grPC3KDTM/b3kEh349+Y=;
	b=GfFbsc1PFDIqHdoqjiLbiHMW0zCg1xfN189CFc6gWm+QNmtiz7DQt/+C7r6jhqxD+xD4Ua
	Tn/IGicJxbzQied+1Wj/Xtb+zUkx4zPRccftfeikYQx5D3jYRlU8LALjRcVJMTsZelaoJ0
	6GEIBLbX7VpRLwFzba0u8Hyn05gIie4=
Date: Fri, 11 Dec 2026 11:28:22 +0000
Subject: Re: [PATCH net v6 2/2] vsock/bpf: release sock lock while waiting for
 data in recvmsg
In-Reply-To: <awRnkbbxYUw-ihGb@sgarzare-redhat>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: jrmmhm.kernel@eldare.de
To: Stefano Garzarella <sgarzare@redhat.com>,Michal Luczaj
 <mhal@rbox.co>,Bobby Eshleman <bobbyeshleman@meta.com>
Cc: virtualization@lists.linux.dev,netdev@vger.kernel.org,bpf@vger.kernel.org
Message-ID: <179698850856.7.5057621115579806184.1852399732@eldare.de>
References: <20261114-kbh3-1-022-fix-v2-v6-0-96b6029bbffa@eldare.de>
 <20261114-kbh3-1-022-fix-v2-v6-2-96b6029bbffa@eldare.de>
 <awRnkbbxYUw-ihGb@sgarzare-redhat>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1852399745
X-SimpleLogin-Want-Signing: yes

Stefano, Michal, Bobby,

I have less time for kernel work than I hoped, so I'm stopping here and
won't send the follow-ups I announced.

Michal, Bobby: the READ_ONCE()/WRITE_ONCE() patch for the lockless
accesses that my v3 to v6 covers left for later probably fits best with
the work on the lockless transport resets you are discussing [1].

Stefano: the two comments you asked for on v6 won't come from me
either. The one at the wait loop would have said that a failed second
connect() can leave vsk->transport NULL. Michal wrote that Bobby's
connect() fix [2] makes that case moot [3], and I read it the same way,
so I don't think that one is needed any more.

Bobby: I offered a patch for the unix case I described under the
ingress_skb patch [4] and won't get to it after all. I have a draft fix
and a reproducer; both are available if someone wants to pick this up.

Thanks for the reviews,
Jerome

[1] https://lore.kernel.org/all/dfab1b84-d45f-462f-9dd2-1b7636709019@rbox.c=
o/
[2] https://lore.kernel.org/netdev/20261130-vsock-connect-close-v3-1-7a9abc=
4e3474@meta.com/
[3] https://lore.kernel.org/all/6bdfe6f7-aba8-4fb8-ac24-62fe020e1422@rbox.c=
o/
[4] https://lore.kernel.org/all/179628461880.7.9850109758188110811.18292544=
61@eldare.de/

