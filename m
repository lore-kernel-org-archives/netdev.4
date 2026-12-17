Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797514052;
	b=jQkA5Xpwc/QPEHLitkpRJnH8rXFb5i2IwTSoYzr07CNzk7WTG0X231mEAexHNHpuq68h
	 YkNnOUY4pIb4mu7XxWhR49Z5dhw12u++165GylBRsbuHFVTA8iOrI+rmMlPNyRF711aRw
	 32X1fzrgIdaNt57OP/3fMyt5k5+O+pfSC0whCJTF3plZVhM+xgi/G9g2paz/PAKtK0duc
	 V3Lc36qqN75crGlFd5J98kC8Ia2P3rcRqKT5YtaBFAvvQfsRPhm423kmx8NPmti3Hxead
	 CvJddLaH5XadyuivKa116eNfAraGsMX8UpVBGDmhl/mepezxp1JodmUbsIwIU/XrVuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CPrfGLj7avFTh3jixZh63Ke4R8VfWOX4Mu+D3rtYGOY=;
	b=i7E7viF/t1Ju4KQVkMwVyGFT3zBTTvmdxcE/y9t6+yi53pkIVl3MJ9QqpfvPMoD7sLeX
	 qY4cCdjS3qky/PfDGqfJOfXH1cdCiB7vLhwXXeQru4wcovRMJqmgIh2cc1Rkx9pglTWr/
	 XaUA03BOTAXn0mczv9iF6aoOBhlZ/r2jnRzjR53TbRUyEFoZ76o6U5jgZT2Kp27NxP2bQ
	 daslvCeoHrmNta33hC/H/Z/y291Ij25Y3LB6GOepXdblHlzuPCqjys3JBz2fUSBweostj
	 XYazUgpodDszrseOUFjPA1r0Nk4ShXWElNTipW7hQNqEC4TaTIgzACLtUnMjWkEz2rQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=vLWmsteH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12CB606A32F
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 13:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F12CB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=vLWmsteH
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b2382bf051so362349b3a.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 05:27:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797514051; cv=none;
        d=google.com; s=arc-20260327;
        b=qQpEOup73FXOrBq0JS4cBIizkv+213mISlsMTlaNbWuhEAlLF+qdXOoAoDti6NOH/D
         Q+wlToOvJ0GP0Sxpn0CYtXy0+HxAsb6WgUlzpv0+z75rKqNd6PjRE/6DVacJIZEANxzL
         nGtABGDkrrK5WzTKv/n20qPWSbIhZT+0jrPayAWkctCWhI3T9ZCh2PIzPFhFNPqWPQ1q
         vsdUXuOnyVOMTPXCA4r0ucXhfo2jj24HSACnYjF8ZPwrpaPdu8xRcpCQCu/3AQrQtXA9
         4GcnOxiwY67JCOLIIMAX7FkeMZlueLO2Mukg3P0Yfz0h0OvfRIPyFqxhfNJIfvDq9PHw
         lpGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CPrfGLj7avFTh3jixZh63Ke4R8VfWOX4Mu+D3rtYGOY=;
        fh=TFskutDUpBVRruEs+iZzNvCLXGVLQV4oor5H9EuoVn4=;
        b=rAqn0VLI6oOTiux0MS3dD5xvBC06spHk+5DJUMdDyCWA8mXn1Qw2HsGsdhnYWW9TIH
         h993Rttrgo8VSm2K7xG7n7ogCoYArhfbcFwC0/JtT/vcJhEIx+Egv2rYia3jGiROXLno
         2NsomJf/gQfimnd6c9p9MiAUBoemEUrDqMoaBaUdqJ6vh2KquGJwgp3yN5iVz/0ipW0A
         wP8O7cciCfNRHDOxbhr/8+TSBG1GxtoJGFv7+9OTsQbt7TgMf9BLZNm9q0652VA2DAn/
         +MN04vd+bLDsjLEqmwmTfxTHKrZL8vaaQRxI9K0nmPIus74HtevsYzd+anpXr5foy//Z
         CHCQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797514051; x=1798118851; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CPrfGLj7avFTh3jixZh63Ke4R8VfWOX4Mu+D3rtYGOY=;
        b=vLWmsteHzYlHi0dHCPw1NVMrMaYqfh0sftwPOuCg/1DaDGnH31yuL2LZc35X73WDNa
         N63oXpB00lB1sAw/b2YXDY8P82mPclm7/WM3SFIFR0DdO1Lh01kvYVuOnpntQprlsEfE
         /AOj9CPNkQTAqdKkpKvrzpKcX7cudrWmtcgEc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514051; x=1798118851;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CPrfGLj7avFTh3jixZh63Ke4R8VfWOX4Mu+D3rtYGOY=;
        b=GLKVvLwpZjmallBJ6lQ/lilJnkdhsrILIn68M+KE1At2j7g/f5BZ/HEOdq1L/iprJ5
         YuWGpImEJHbB7IO4ydFQaoduVo4m+zWDEbDQVQdYFWRY8ti4LD9f1MLcoo3v9EzWkmjT
         jZyWMzpGDj5u6ijuxrTdly6/VxmkHhH2ZT0bFo3S28DrixoyASexilweVfXLjFuZdUUY
         CRLfurzGG3C+Y/+toJh/0HQ72TajnyOXp/tPt5r8oNQmLYo7t3bb1QdmULuRmarKi5+h
         2j4H+PNqn177ukM+rb0klFiNM5mdy6HVmIdpj3kmgR/jPXQnr+il2YN+e5aeBaCOGKfh
         dhWg==
X-Forwarded-Encrypted: i=1; AL+hErFFttC2mIaIIGvMksac17ZhR7/vOOjCLRj2NJ9un2vtU0bO8sBt4XG9zn9qj9S3QgEhhNwiZkk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0dYYpUbKegHWO62yhzRdwC6JBURin8LlVblKBtwVZR9+PYyGI
	nCbggLVkDeAY0f+H2TN6xrdc6vWwGxtUHqyQt6P9L94KraRI7gGz8quSilBF7UYZ7Hjyoo4aiDC
	BwocRGfk7HXWipRGfvtIHlkrbiqE0FBp/4v6HZWx+RjTTZtiGmar/rQ==
X-Gm-Gg: AZFdTZfnNBYs6UKummpI+PucLnSS/5WQWwr7ld0ARR74pKdMNK0bFpjy0UbS55ZN4CX
	bwEHggkCmWwsYutZwj96dHwcfoxGiRgAQ+t8jn1zOMhID/gLDZ8zWGyKWvK9maWhPsM4gBXvjcv
	ZPl//P/2H+uiXp+wF2u41wfH0xU19061S9sVk0EEJlw0szTpGlXPMMDiRKpDJaMqRhy3ARBpOE+
	RnJr+c/U5ebGyWGMzp9Jo22SQJPRyW4vRSxh0uaykTExZyVfV/ryaHiKtLwnxrT8zHO6mJ73taj
	SUAatAZPCnqbl/1xkE3HGmQxGTxNB/C1D+Cl3HnFeuHr55GFDXmYpjrPs6m1aTfu7AJp01ZjjgN
	Jyt/8lRMJHTeF2owxbVP3ou1IBP2gq7l836QeyvZ4UUp0kjFdNiqvDA3+M4cS7FQt3x6Vbk2iwf
	WDlhoR9d8N5uSaM2RaFNudru/G2qZ839xlBIC6+2pGu4th0rbKTbOzmMwHjpvPsdGy1aLJwNlAD
	0MDCi443n/TBEpHkSRQe0mraKKh
X-Received: by 2002:a05:6a00:b50:b0:881:158b:ea8c with SMTP id
 d2e1a72fcca58-8f210a10948mr1452611b3a.26.1797514051329; Thu, 17 Dec 2026
 05:27:31 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CORE-ATNO.v2.r0.20261209023921-1@mojatatu.com>
 <179714931335.3136.17764672995718412632@kernel.org> <39644d23-a985-4fbe-8746-51b4380374e5@redhat.com>
 <CAM0EoM=0POQh_NrWF7R4No_NSqR1r3XZqSz73OFYRavirQ59WQ@mail.gmail.com>
In-Reply-To: <CAM0EoM=0POQh_NrWF7R4No_NSqR1r3XZqSz73OFYRavirQ59WQ@mail.gmail.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Thu, 17 Dec 2026 08:27:19 -0500
X-Gm-Features: Aa3M54rTbu2PIxTUgzcmfBAOwf52lZG4AbaU4i61QGNZm-OxkNsMb-eQZZ05fvQ
Message-ID: <CAM0EoMnwZxSkWDJw80EDRxjugG7F9Kkvs6Vo0uqYSMHSSsOu7A@mail.gmail.com>
Subject: Re: [PATCH net] net: re-notify tx_queue_len when a qdisc resize is
 rolled back
To: Paolo Abeni <pabeni@redhat.com>
Cc: netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, willemb@google.com, horms@kernel.org, 
	tariqt@nvidia.com, eranbe@nvidia.com, jiri@resnulli.us, adrianox@gmail.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 8:25=E2=80=AFAM Jamal Hadi Salim <jhs@mojatatu.com>=
 wrote:
>
> On Thu, Dec 17, 2026 at 6:34=E2=80=AFAM Paolo Abeni <pabeni@redhat.com> w=
rote:
> >
> > On 12/13/26 09:08, netdev-bot+sashiko@kernel.org wrote:
> > > Thank you for your contribution! Sashiko AI review found 2 potential
> > > issue(s) to consider.
> > >
> > > Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
> > >
> > > If you believe none of the issues are legitimate, please reply to eac=
h
> > > issue of Medium severity or higher and explain why the AI is wrong.
> > > If any of them are legitimate and you plan to respin, please let patc=
hwork
> > > know by including "pw-bot: cr" as a separate line at the end of your =
reply
> > > (one such reply per series is enough).
> > >
> > > - [Medium] The rollback notification in `netif_change_tx_queue_len()`
> > >    (net/core/dev.c:10237) ignores its return value.
> > > - [Low] The re-notification is added on the shared `err_rollback` lab=
el
> > >    in `netif_change_tx_queue_len()` (net/core/dev.c), so it fires on =
both=E2=80=A6
> >
> > I think both the above should be addressed; the `low` one using separat=
e
> > rollback labels, and the `mid` one adding the mentioned warn.
>
> Not sure how the scripts missed this sashiko message.
>
> The low is actually asking for a commit message change (unless i
> missed something)?
>
> On the medium:
> I would argue it is a best-effort rollback - even before this patch
> listeners were never told about the rollback at all. Re-notifying and
> reacting to that would be very invasive, for example
> tun/macvtap/ipvtap will have to allocate new rings again when already
> under memory pressure (which triggered this failure in the first
> place).
>
> Would the following suffice (+ shows the patch changes)?
>
>     err_rollback:
>                 netdev_err(dev, "refused to change device tx_queue_len\n"=
);
>                 WRITE_ONCE(dev->tx_queue_len, orig_len);
>             +    if
> (notifier_to_errno(call_netdevice_notifiers(NETDEV_CHANGE_TX_QUEUE_LEN,
> dev)))
>             +          netdev_warn(dev, "tx_queue_len rollback
> notification failed\n");
>             +   return res;
>

forgot to say
pw-bot: cr

cheers,
jamal
> cheers,
> jamal
