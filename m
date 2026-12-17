Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.210.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797513940;
	b=OqjzSxtPsLzdViB5vGIDpMHNxL/dTKnik7RDfKyLw4nL2xWmAi6jkwi3pBOdfv5dgAZg
	 qTnhTqOX9VfPWFTYUeUjzq1SOd6N5nTf9i8FbIF9nRN3zqDKfzuvkWY0G5j8meu5YCffw
	 WBXx91ooGl9i7MdQ/QciuO8vzcx8tz+3zl+SN8flG7YkYeU/kPjbhlt2nCHQ9gcGMA9qz
	 HmHaX6yDsIE9x67NUc3Ze9/flrlYJhVWfOMuVBwJfuyYM3hk7ba2gr+E6p67AGp+6EZOE
	 A4JvGcxyUM/a7A0o2oH8HrLYsImZU5PES9rZQaTpl+MnbbFYhVKsG04s3+O6b1dUlPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gUJWHbEJpZP5wOT8A+cScCLzDHJq4HGpwNemcJTQLvU=;
	b=aq1t4FEarNhvl7TIOxFSdZqAAE1cq/bzVMYzGsbdBz1S2IyKkrcxjIzLOaET54wAcrsn
	 0iM0P8xOBP02lLxZLOsRsjA41SHelAQdqMg5kGfYoJg8VoAAyHgeXQ7vi6tjuQLYRU2UW
	 8MPQzDRkFxb3fcyq9z7plk7K+OaUcRgsJKuamXynmyf/DrgfV3hzL+CrjAK3Uf5Cg/Jdo
	 IOezltzJ82XRUBoNOJme0rFfINznpUh/J+q+bIbB5jE522IoB7pXXr1RD6JtXu7ONSTuc
	 BWaj2rE1cDptpYOVm2c76JhmMvIaLRHphnwBU51W/uxdOdXxqrsXrksSiL1PfVwPrdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=ZyjYFKd1;
	arc=fail smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE85606A323
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 13:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABE85606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=ZyjYFKd1
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-89d6bd67045so343729b3a.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 05:25:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797513939; cv=none;
        d=google.com; s=arc-20260327;
        b=bal217hCbuLtGsmwVWFmYe1OxmkxjpTq4XX8Kft/DCxETqSLbY43v5CpR5bNJ/ouDU
         0lpUv+HbsITqf+ijZPJjgPM3hmWNB6WZJQIoRHXATam2uJQnsvl36e4O4K8kr2lvz9nM
         5xrfqxizvUGruK+A++rj+Uu//wOSUZQjjY1wgTAn/2DHmb7moa1urK0z3lz3fdUpH8am
         Wk/bueW4zWzon2NQhj9hxeKMYG8t75Aj4N+KgZo3u8rhaF04TI9FP5yEH/3ED4bEunpF
         RBFjrwy93omeYILAdC2lacdV++36Fqh9Ok/OpWgXaiSwcQBSSQaEZej/eQkwLOCql1QY
         /QPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gUJWHbEJpZP5wOT8A+cScCLzDHJq4HGpwNemcJTQLvU=;
        fh=xcodHe3sinuZ3fvmgePLJqj4B5UaGV1VFZlPeOETutc=;
        b=NpYJpVh+XG4RPDm2B/1zXU0Oy/1Jir+DKZTQLG5URzGPQ59bkZwqA6zKfbBnmd8NbJ
         51k2NEIR8lYkeWmo3ZcvqW0uqCDe8e0XD0GMFjb2XVlD8Xv0EM6gZs1nZDdb0MLTIyLD
         i1ZUcwDEQATfvrl6nCctw1PX5iG6eLqR52dtxS0ovd5vF45K5pbYw/nupTW96vGWPFAU
         0oLw6sSgTpcvV0DcRwQBlQ+DhmFATOE67E0fsp/nHfdVuie62N5c8b02ZV5SeSHgdwHT
         Nkx4m79WXw8flGEDXt/tOLNllaFLNCBjin5ikGOOvkC8N2u9Yb9nL+oI488Vt9I65+mP
         oURA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797513939; x=1798118739; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gUJWHbEJpZP5wOT8A+cScCLzDHJq4HGpwNemcJTQLvU=;
        b=ZyjYFKd1PlmhWyXYqLKbM5nPCGRQyVmocTCzTqZbpKjq42x0y3jgCW7YoDIQsGZEis
         wdpUu2i7tcz7R73f3FZnGsApe0e/rgGDLEf91mI0uLIiSfN9Esx1QYuhlTgQq+H6B4DL
         nIeBA2k6sjroJmtx6F3SqqFaN0Io4QYaXxmFI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513939; x=1798118739;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gUJWHbEJpZP5wOT8A+cScCLzDHJq4HGpwNemcJTQLvU=;
        b=KQUsaSQnndVD2hg67PRt4SrdNrlXD37e+hMZyjK9GTLrq88mPukz4te6buPYuU+l0h
         VwmhmFXEQ/AszhJrdbPqfTl7JZLeNz/mgvrh535QMkHtoz0V5Mve7AX7kKq4wjBcsUFN
         ZLlDT3LY0QzzEc7LDZECrL7Mb9nTcXGKPgh1yB0wVuteyyYUCJoZBcyJ0UPAK00V4Npn
         F7k+AOB6eZo3B7WwRTVXFNfZbgH0z1h9ljA+l5lNWjHbhS5Wx0YYbADB1W2ztkYQ5wcf
         Lsr8rqiELIg/cVBGqJta7a5+STYzGb00gMCDUbhG/m3HknA1XXWne18ziBo6CcJR+vNS
         iWBQ==
X-Forwarded-Encrypted: i=1; AL+hErFK+GZLXteh6MvT0RqgGZ3MWNphflxLSiwsBQ8ebv+p9pnWA9GruuRiEFcCAkutZzjUtGgGTn4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUAf+JEY1Gah3kmT6y5CTXE4hiCBSX0Z40kXoeaGsH4JhQoOmx
	VJ0s2aMbqkZGYHLhL1oM5jvn5lqDB7TyVrFqakZ8IPtNqeNmdoTOnyy6/y3UQxY6pY3GzSCRlfq
	gSh+7vIAZTccZMSPUhPzZxIRJti+bFWQLYwqaaDhL
X-Gm-Gg: AZFdTZfxzvr53IxSKh2NArKTW9eJHTd46wmNR8OfHSyhMg7VMCVYdknk4hfAhM/VrHh
	6aYgoiDoKT35Vcm8ELPqO6xt1xCVsYc5SQukECQ7A22gjEaM0H1tG5Z+0lXBeefeSHqhj/kJpkw
	MqmwRFkx7Yq4MNkSduLzF1tZeDo0nUrl6O4FiZQUYpGto/gbw7HV60jO9LDuGA4I6hx/O05WwCa
	0tB+KbI/CE88lS+Mrv8GS8wcta1PjOncXPwBzaldOYvtlT7sQDOy0JttizlYRchRiK0cxcXNM4p
	bpzOZcTJ++JlAplsxv5FiVmfPDxNoptBckdE59hsnIR6jue3MqvdobSAqfELwFJJEQ76D/RvF6i
	23of76IB9nIMJl5/K5/09ZfgsnFcchCfICoEvZw+Cf6Zn+F1Na82VbYbZWAX9EVCb6WPc8T3k+h
	AtZvmUi5wgYcIUvonWnh0aJ/FSh/KruvyilJNIupWDFpINL9YU/cf47vKiJtVktJgZccZOK0bjP
	SMxZwngXZzvT5DqxBwcJ0xFK6Eo
X-Received: by 2002:a05:6a00:1a8b:b0:8df:49d8:9c9 with SMTP id
 d2e1a72fcca58-8f188dc9136mr2190501b3a.31.1797513939083; Thu, 17 Dec 2026
 05:25:39 -0800 (PST)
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
In-Reply-To: <39644d23-a985-4fbe-8746-51b4380374e5@redhat.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Thu, 17 Dec 2026 08:25:28 -0500
X-Gm-Features: Aa3M54oXZFSG0fGx-Sj7TlyBA7csOWpObmbBCWb1rsVR-kU3xLRflTqLp9qhfW4
Message-ID: <CAM0EoM=0POQh_NrWF7R4No_NSqR1r3XZqSz73OFYRavirQ59WQ@mail.gmail.com>
Subject: Re: [PATCH net] net: re-notify tx_queue_len when a qdisc resize is
 rolled back
To: Paolo Abeni <pabeni@redhat.com>
Cc: netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, willemb@google.com, horms@kernel.org, 
	tariqt@nvidia.com, eranbe@nvidia.com, jiri@resnulli.us, adrianox@gmail.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 6:34=E2=80=AFAM Paolo Abeni <pabeni@redhat.com> wro=
te:
>
> On 12/13/26 09:08, netdev-bot+sashiko@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issue(s) to consider.
> >
> > Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
> >
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >
> > - [Medium] The rollback notification in `netif_change_tx_queue_len()`
> >    (net/core/dev.c:10237) ignores its return value.
> > - [Low] The re-notification is added on the shared `err_rollback` label
> >    in `netif_change_tx_queue_len()` (net/core/dev.c), so it fires on bo=
th=E2=80=A6
>
> I think both the above should be addressed; the `low` one using separate
> rollback labels, and the `mid` one adding the mentioned warn.

Not sure how the scripts missed this sashiko message.

The low is actually asking for a commit message change (unless i
missed something)?

On the medium:
I would argue it is a best-effort rollback - even before this patch
listeners were never told about the rollback at all. Re-notifying and
reacting to that would be very invasive, for example
tun/macvtap/ipvtap will have to allocate new rings again when already
under memory pressure (which triggered this failure in the first
place).

Would the following suffice (+ shows the patch changes)?

    err_rollback:
                netdev_err(dev, "refused to change device tx_queue_len\n");
                WRITE_ONCE(dev->tx_queue_len, orig_len);
            +    if
(notifier_to_errno(call_netdevice_notifiers(NETDEV_CHANGE_TX_QUEUE_LEN,
dev)))
            +          netdev_warn(dev, "tx_queue_len rollback
notification failed\n");
            +   return res;

cheers,
jamal
