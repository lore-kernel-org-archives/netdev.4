Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685169;
	b=kShej2EEpYsDnq9+pfjf8QpUKVyCcVIKsr6PVSZquU8FaM+SxK8X1P2s9NSEqD5VEwcd
	 6uafcaUWb1ChhgkC9padQTFqLJ8yaUhV0htBRwRy/VeUGkN16BDRvNTimz4MK7Q6Nvpxx
	 ZkeYJ5FCr995b5tso82yiBhCYr9FCHDgvJaORekHpdwJCiG9l3X4q9as31u8/xhf/9EhQ
	 od/2MCnuBh8vQ4bf3NuHETba90uzJ/YbZfgYfwi2V/BlACBMZMi2bbUGsQSWnFHL0aU2S
	 HFO4f++6kIkszZKgIKhGn8KggoD96lcYluUfRkSQKBJFzBhAHCioI5Bb44UvNFrQUrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SFh2MxxKcgoVeazJ8V+a5QRUM2TApEmG/wy01mfC4Lc=;
	b=qP2DFRrjz0rA0IPRuJGDHLkeEQJlGA5/XxrJ7ThLbaXEwV6HxAHBzwwn72PRqpsnf0CJ
	 N3MYOzrXE0UaDT/jLikv7cMdiFd1fJIU9o3a7AEBD11uBVCd1/LLINF3h3neV8vmuiuFf
	 u5AsqEFJR6Y1UNZEI6xCybVyolZYodw2zviRx6c9ZZJs48LO4QNt4EnPUbWv8L1PRzZep
	 hctyryWqF8HtWxQoAjalr/iA+U+rgTFrw/69hENmwyMrfMSkJDfMJsCoza7mroA71RnaV
	 omOffNVUhXBCMqDYCBd2y2cshFb5FRnAivaSenwrXerMkcoryw8wzle0B7j9lYnODLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1Y5iZJ9;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E453606A32D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 23:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E453606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1Y5iZJ9
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so38892525e9.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 15:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796685167; x=1797289967; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SFh2MxxKcgoVeazJ8V+a5QRUM2TApEmG/wy01mfC4Lc=;
        b=m1Y5iZJ9oNaWArTolcN8Jn1LGotpK56VG1b+ZJCxzO4vqRKf2osc+EIZPf7j4LWq/V
         ndJtwruN8JN56gvO0Ff+PMv4WB9Gqecqqu8EVqTBz66PYL15ini2oySHAC2T51MeJF8h
         4L7bz5goIkirkN6qQotoMPbtFemuSaQU97n4ORBi90mE74kSC2HOhgWBNKnDZpNlke25
         ohC/Bf/KaHHedlzI01rcXzUNrzwVksTIcz26hGOhP6ob/ljVN1NqKLc9eQVoR/G3EQ8c
         VcUHtY+2m1x2wdG53+m7XrCmBzyVXfIO39utAcsYMbeMMYUiAA0ALs6z+rlQkWi2D4a+
         aaXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796685167; x=1797289967;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SFh2MxxKcgoVeazJ8V+a5QRUM2TApEmG/wy01mfC4Lc=;
        b=eagnRifto7oRKoA4PSIur7ecfouqMplGwGtp8ySL3rFXlaoQ/8W9FqaWVjMNaZQJws
         HsrvmvzDab+o8YWmv8MLFSI7yxJR+1z/1CxUuFVz1bl5vPze4S3XaDhwxZ/VHT0jaXnB
         d4a8cxU05LUDWuq0enD3o988OwyTTVY1QBqmICHWEwr0LTlcB069pjdcgrgO4cs38RSD
         60WXn4Fb4CTZw1aS9N3e5AA24UFGsDYClfzUD5hTgoL7Ox8DePciR7CiGOrutlE1nklm
         ik7SgCxnU8SDbhvkQgx6aZCYARldZHx3w7l9ZyH4+eKMHDA7PE7fEyU48dbYc+hK1zRx
         NgJA==
X-Forwarded-Encrypted: i=1; AL+hErG/+CvmHNtv1VpEYqFFfvt1Po5t4t//QhRyb6feXiZeLraBHgFj0w/gsbWpvaG9NsIfI+bDKjs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ULG7B4B7Iiu0+5QiEvsbEWYqgZsHaupeoMVrwIn1NHTH95869
	LGnj2njRd+8mKM1QBO5bZ013bhxmvqXqetGu0f8I2y3/02q8zqxwuOOU
X-Gm-Gg: AZFdTZetV5CBXiIs38d3rx+HIcYQSOKuMMIK8tgBzAhL/Xwm7L9c6SnrImgQG3I3+AZ
	EJ9F8Tjm6R1GUh3baVgtmEOmcHTK6bFYRG25ZwrwXqByUf/W14P1OHZRODHfRFBSFvDPYG2PgiH
	g5HGP7kxebq5OsVhcMfO2LMCcrLKB4aih21lVwJgTkhihsd2F00kMKCSRY8yFRtSzz2Y49ydXRc
	1xz1cWn0qYIcsnIjSyjZuqNUVQwtKsAMVp8TjnOrwHLCBXKegRVMh09JR5+SPPGrT8uLNbBwqBy
	u7l+/nA77L7JByueFBsmMw4i4bQWli/ucFy9Yjt2kNQ+vZbMB99jgcGw76SAP7921fzxcsrHBXt
	QzwSQ/TyZXn0QwIPE9eJ9gHEZBaMVfhsiQh2DyXE0sS/6tmaYIFU75Drb0RgvZjlRh3Wer6VMlU
	etpAppgouYYMAgCrCSdL7Vfxt8GPr2UFd01EtTUASjq2XkdtCx+etCnlojFiETz7rhN273SH8KU
	Pno6T1TQUo+Nh9kC/ToskPoteMzu3PspjnGiPZUzJiY3he0qzcJDpLCn1ywggClV9CoFQAuZk/b
	/Zyp+1fJ99sSgc1TtrdakQ5qh4f6ViBzrvKhCmrnPwAS+uuzjjjhLugmqhHDaEJW
X-Received: by 2002:a05:600c:3b04:b0:4bb:db77:2a5f with SMTP id 5b1f17b1804b1-4bbeb8bcf84mr228000175e9.28.1796685167307;
        Mon, 07 Dec 2026 15:12:47 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07f60385sm16059485e9.4.2026.12.07.15.12.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:12:47 -0800 (PST)
Date: Mon, 7 Dec 2026 23:12:46 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Shawn Shao <shawnq1@163.com>
Cc: edumazet@kernel.org, kuniyu@google.com, pabeni@redhat.com,
 willemb@google.com, davem@davemloft.net, kuba@kernel.org, horms@kernel.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH] net: sendmmsg should count messages before copyout
Message-ID: <20261207231246.3a9e1e26@pumpkin>
In-Reply-To: <20261207144312.4092480-1-shawnq1@163.com>
References: <20261207144312.4092480-1-shawnq1@163.com>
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

On Mon,  7 Dec 2026 14:43:12 +0000
Shawn Shao <shawnq1@163.com> wrote:

> Hello,
> 
> __sys_sendmmsg() increments datagrams only after writing the successful
> message length back to userspace. If that put_user() faults, the datagram has
> already been sent but datagrams remains zero, so the syscall returns -EFAULT.
> The compat and native paths have the same ordering.
> 
> Count the message as soon as ___sys_sendmsg() succeeds, before the output
> writeback. This preserves the sendmmsg() rule that an error is returned only
> when no datagrams were sent.

Haven't you just moved the inconsistency?
Now a program will believe messages have been sent, but a read-only location
for the msg_len will contain the wrong data.

I can't imagine any real program doing anything with -EFAULT other than
logging a fatal error and exiting - it usually means everything is in a mess.
It isn't like a partial transfer where reporting success makes sense.

EFAULT is pretty much like SIGSEGV (at least one Unix I've used defaulted
to generating SIGSEGV as well - you had to catch it to see the errno value).

David 

> 
> The unprivileged AF_UNIX datagram reproducer places msg_len on a PROT_NONE
> page. On the unmodified kernel, sendmmsg() returns -1/EFAULT while the peer
> receives the datagram. With the patch, it returns 1 and the peer still receives
> the datagram. Writable-output, invalid-input, and invalid-payload controls
> behave as expected. The patched-kernel harness labels the positive case
> NOT_OBSERVED and exits nonzero because its assertion expects the bug; the
> return value and peer receive are the fixed behavior.
> 
> The Gist contains the reproducer, initramfs builder, kernel configuration, and
> baseline/patched console output. The staged initramfs was rebuilt and rerun
> after fixing its root-directory permissions; the unprivileged reproducer then
> completed with all controls passing.
> 
> HEAD commit:    28a23309c8e40d651faf4cc3cc9b71458a11b987
> git tree:       e278a1c710c228a94d5da930ac0404597987c57e
> source version: Linux 7.4.0-rc5
> architecture:   x86-64
> compiler:       gcc 11.4.0, GNU ld 2.38
> QEMU:           QEMU emulator version 6.2.0
> 
> Gist: https://gist.github.com/shaos26/781b3e555e8339484c85860a8d2197ca
> PoC: https://gist.githubusercontent.com/shaos26/781b3e555e8339484c85860a8d2197ca/raw/26b502efa431555b37c3a9ab1831792a589a46cd/poc.c
> Console output: https://gist.githubusercontent.com/shaos26/781b3e555e8339484c85860a8d2197ca/raw/ce97447120eba1b60cb22467229bd2e2b5bfc3ac/console-output.txt
> Kernel config: https://gist.githubusercontent.com/shaos26/781b3e555e8339484c85860a8d2197ca/raw/39b94c93dfe48facdbad39f513506d2df1040007/kernel-config.txt
> 
> Thanks,
> Shawn Shao
> 
> Fixes: 228e548e6020 ("net: Add sendmmsg socket system call")
> Signed-off-by: Shawn Shao <shawnq1@163.com>
> ---
> net/socket.c |    3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/net/socket.c b/net/socket.c
> index 08658a9b8065d..d54ebcd525523 100644
> --- a/net/socket.c
> +++ b/net/socket.c
> @@ -2853,6 +2853,7 @@ int __sys_sendmmsg(int fd, struct mmsghdr __user *mmsg, unsigned int vlen,
>  					     &msg_sys, flags, &used_address, MSG_EOR);
>  			if (err < 0)
>  				break;
> +			++datagrams;
>  			err = put_user(err, &compat_entry->msg_len);
>  			++compat_entry;
>  		} else {
> @@ -2861,13 +2862,13 @@ int __sys_sendmmsg(int fd, struct mmsghdr __user *mmsg, unsigned int vlen,
>  					     &msg_sys, flags, &used_address, MSG_EOR);
>  			if (err < 0)
>  				break;
> +			++datagrams;
>  			err = put_user(err, &entry->msg_len);
>  			++entry;
>  		}
>  
>  		if (err)
>  			break;
> -		++datagrams;
>  		if (msg_data_left(&msg_sys))
>  			break;
>  		cond_resched();

