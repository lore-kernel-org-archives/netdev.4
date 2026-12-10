Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796939668;
	b=PiZmxOBVE4I+sfjbWm2MbP02Ymz2ArvoaTSpNu4Sce47QSP4HW2nIZMSX8Wpz0Dmpxco
	 0SfqijM8OOvZTa31wcAuWAvZSky6xfcpfxiyVhq+5aYEmWbt0FIhpbBewLHBwYghD3m3H
	 TSZRBWcJ5vIpJIRLpS6j4rqNYkM+0WJqY3aRXaBhAEWpiXTGSX6KT9VcQ3+/jdyqqb5iy
	 L2MWARffwQxbk7N3bmpUWGsCtKYJMo6nisbbEcbAg9omhnHGL88y+gB/dK+qxGVnqa36e
	 72eRiNY2dY7o+nBKRXECt0wnLSfbdPbB356dKFqeZEsH2XXIWPmnukgMEjW0aZC7Spw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=NLc9tV70U0IxHPdGT0pHJJiv1IziUBF0mEhJhXXz0lM=;
	b=WgUVtkIX5uXLQg3RJN6ycJ9Bew02Gsezrugg5hMtrpgciS5uAxbSCm+iLQDTt4DKJTz1
	 D3AQZR4q7wFH9wciKGS0Mw07HBWg7iMDBy+UgrnUHisjWe5dOLGlZAJtNfIznnUGfWaIa
	 fzoUzgi93kU6wLyIxGfPt/v/GquMBSsXD0eztPsdyfq2R1mGxY0ADf0pxUpMnCOHiG63T
	 aqlps4APRpQ2Y9x+JbATO3pDk2t5x9585hhnl3dRzcY6iZZUY+WGWJbEW8LfcTR/TsfrJ
	 6zS4dTjE2FRDZDRPLXRdJh44Ko1feLK7eGbEgfIbsQffKnG6rkvIj+nVhPBW9jJOi1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gtiojXLh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7804606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 21:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7804606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gtiojXLh
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b869ea8224so3856a12.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:54:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796939666; cv=none;
        d=google.com; s=arc-20260327;
        b=OgPD+SGpCWbaJ5w0Owr5a/QKf0Abvk3igfcqAF9Ec4w+bGKJaBaYGlJxmZEGapuTUT
         wuq2JDNg73pFj+IvYL9qS9QHNwnPg2rFEIhFLpu/2yUpS7Aowfg5e0snUaA/P/1OYmtA
         93Dy+7L5TH9WGdGJUJOwV5zcmmpJeTQhTi0Ztxn5db1mChsN7h8KQ/Ypx2bobVNoFJQy
         6lADjR/1nW211G0oWBjB+cCjSSxklYnfdgv/gnb0hELKt+lJdDlrslrXxSz8agCeLP+w
         ak9barxKP2nR9XeWlIoyXEK6MTNgmSvRzWHN9qKkvYjMWE20usfhj9cRLtQprPR9BrjP
         JfLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NLc9tV70U0IxHPdGT0pHJJiv1IziUBF0mEhJhXXz0lM=;
        fh=b6Yb7Qy0rwJe81Qv3P+TcH78NQ7Cd1nKO8ea8GP6YcE=;
        b=WiLT8LjO9MNkGNEs4bNQisSGlq+4b2Khg7Ff1aPgIKTytlL0T4Xjo/PfrULrKB58Gw
         eTJoHNnKB8uWDSDvKRK8prfVH8Kqx7Fn1yHYQVIItJli/goW7leWmpqLu3l7U+v3fBzd
         XnCw5lW5YhWULSns1i2QXz9+6ofP1Ya8bI1ygdSTY3CzKt41A6uoPl9+Pr+npbq2WEtD
         iP47v0V0XpthpM3Ttoc/ACiAaStdiPrayM+IYZO9vPMtDpKeFDGR9k/CkLNJrujUvuv6
         c+cUuW2wWvDKRmUVa2uM6d2KN7t6mukKPwwA35Xr5WE8TNCpUnx8l2oaJe2Fx5r6ulv5
         ynpg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796939666; x=1797544466; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NLc9tV70U0IxHPdGT0pHJJiv1IziUBF0mEhJhXXz0lM=;
        b=gtiojXLhS4ey0JlEiieyhSnCOk28R66ijajQsuB2hsb/rL27mKKITL81CKK2A6JkNI
         oo0UD/EwV7wnMH8zvy81NIQPnzIMCVLdbfOq5vdCa/Z8ttWIGGRHogtkSfUx4mxYCwUn
         jFO9KDl1eqX2huLTT4zRNEu//fv4FZwUEUfXo0NKkEnjEBe5em1Cd7/UC2PiHkBZZU61
         v5bGtKWVHMqdW0osFss0hv4pXFa5dfIeHaJ9g3SX9AIkdt0/X6wR5aET+9KUrE4IHKpk
         Wh02i43MNWr6swbEb5qUuMhd8yDqUuKZOY0vtqe3xMn2Og4qPr0Yy8WvWYpQUfIXp+VK
         nsvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939666; x=1797544466;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NLc9tV70U0IxHPdGT0pHJJiv1IziUBF0mEhJhXXz0lM=;
        b=MowsrjPhOo4TVWmKogAhSJ0XAEn1Ju72xtyZkXjkjhppvhKF8mML7BYJhE1No3a3R5
         wK7EWntB32t7Ard/5Z1+y4lz9PxMByNDP6DJtAv9V2LnJr3dwcQF1N474CoNa7tMMCcm
         6bdgTsKut9G825zS0z7sD2v1MjJSgpxZWqJttuDNfGITY4IS/95ra3WaCBpmjeRPA0+4
         KECNHecpCRh0T2BqNlILgXFP+O+qqndpizbuGqBcU4smnYk8RI/cBduy1uD3Ay2E3Lue
         wyILxe2blAYMwwTdXTQm3qqx6r3vCIcxoGDA86tmuF8EzVuRfisf+HRlh6H5CtQnnACn
         Y+zg==
X-Gm-Message-State: AB4q+uFaKSLi02oq5dUA+k6EYmauZKvjfL8Z/A/Dsd6TrcF+apL/fS3f
	fJ/oQLwRgdxl0UsTFUaIfGF7c2+PAFfcbdLBo4gmv8sODW6xdAIpsztpHoMDRM1P4a96o5sFOVd
	+7G7iS4t20WhdN1fNW1WbI2k8m9/kdCVcbBRogLdA
X-Gm-Gg: AZFdTZfgdMT5Olj2R9oSGu7a09A3Bm9Ne7rUOLaKilwMonKpBH9OkQ0+ls60OM1T0z3
	g+JY2u7EduREotCvbRqXc7w/sp2E/JNKC7+EWOvm15fnqG2Jaa4RhUKWu+EHu4Y/ve69Zo5i25z
	PaurPcow0Uiw6B7oX+h4FtivRK190K/6UR+WvcwbEhYi78fmwdnY9y7x+1PMytU0xdB71LKS8ZF
	uDl4i5CBScvrn8g7DHFZKT9SKlQIIPTIR0NWzOe3JcrVqvrX8t9OBuZZjY8h91+MDzSsn8+9c4g
	Z/NHChj7JJ7VF6lGG2ct2yhjSqi4FgOV6pudY0jDVVbYsvRrXW+mPiZZrrwk8NO1GZNpDt9Tv/H
	wETeMX6XOjpVJ70o2yCCj0bj724KTIZYEw76m9Y348RThxfGONb1dx3jz+vbPryqK5X+CICkeRy
	I84SeFygn7DprhpG7haiERB4AFKKIBOjj/s87mOSaaCyRRLAvOssFNFPWd/T25UFdPrpjAYg==
X-Received: by 2002:aa7:ccc4:0:b0:6bc:c231:f8e1 with SMTP id
 4fb4d7f45d1cf-6c17a8366ecmr12386a12.22.1796939665648; Thu, 10 Dec 2026
 13:54:25 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206163029.238173-1-idosch@nvidia.com>
In-Reply-To: <20261206163029.238173-1-idosch@nvidia.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 13:54:14 -0800
X-Gm-Features: Aa3M54obWuhxXNYEG-7NrwRhD7Lhif1hyNY99xKP3A1hbgjMDeFc_elNhOu3pn0
Message-ID: <CAHS8izNimO7umDCmy+W_i9W5BjRuB6vnE11ypDu3y1XyAiqtyg@mail.gmail.com>
Subject: Re: [PATCH net] netdevsim: Fix race when toggling psample
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org, 
	pabeni@redhat.com, edumazet@kernel.org, andrew+netdev@lunn.ch, 
	rahul.priolkar@asu.edu
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 8:32=E2=80=AFAM Ido Schimmel <idosch@nvidia.com> wro=
te:
>
> Nothing serializes writes to the psample "enable" debugfs file. Two
> concurrent writers can both pass the is_active check and either take two
> references on the psample group or drop the reference twice. The latter
> results in a use-after-free [1] when the group is still in use by
> others.
>
> Fix by serializing enable / disable operations with a dedicated mutex.
> The devlink instance lock cannot be used as the debugfs files are
> removed while it is held.
>
> [1]
> BUG: KASAN: slab-use-after-free in psample_sample_packet (net/psample/psa=
mple.c:380)
> Read of size 8 at addr ffff888100d60550 by task kworker/1:1/63
>
> Workqueue: events nsim_dev_psample_report_work
> Call Trace:
> <TASK>
> dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
> print_address_description.constprop.0 (mm/kasan/report.c:378)
> print_report (mm/kasan/report.c:482)
> kasan_report (mm/kasan/report.c:595)
> psample_sample_packet (net/psample/psample.c:380)
> nsim_dev_psample_report_work (drivers/net/netdevsim/psample.c:125)
> process_one_work (kernel/workqueue.c:3497)
> worker_thread (kernel/workqueue.c:3580 kernel/workqueue.c:3661)
> kthread (kernel/kthread.c:436)
> ret_from_fork (arch/x86/kernel/process.c:158)
> ret_from_fork_asm (arch/x86/entry/entry_64.S:245)
> </TASK>
>
> [...]
>
> Last potentially related work creation:
> kasan_save_stack (mm/kasan/common.c:57)
> __kasan_record_aux_stack (mm/kasan/generic.c:561)
> kvfree_call_rcu (mm/slab_common.c:2061)
> psample_group_put (net/psample/psample.c:162 net/psample/psample.c:209)
> nsim_dev_psample_enable_write (drivers/net/netdevsim/psample.c:166 driver=
s/net/netdevsim/psample.c:186)
> full_proxy_write (fs/debugfs/file.c:389)
> vfs_write (fs/read_write.c:665)
> ksys_write (fs/read_write.c:719)
> do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c=
:89)
> entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
>
> Fixes: a8700c3dd0a4 ("netdevsim: Add dummy psample implementation")
> Reported-by: Rahul Priolkar <rahul.priolkar@asu.edu>
> Closes: https://lore.kernel.org/netdev/6b119c46.be2e0958.18ba9b.19f8@mx.g=
oogle.com/
> Signed-off-by: Ido Schimmel <idosch@nvidia.com>
Reviewed-by: Mina Almasry <almasrymina@google.com>
