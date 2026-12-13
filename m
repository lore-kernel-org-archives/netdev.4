Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797152438;
	b=03ea3QPINZuWdhqEEQVwWw8VXPh6Fa+6cszL+ov2esoHo78bFF70hDXsptU3R32/2Oi4
	 ytzRVZ9GiBjuGbQCpoe8tO3uoikzyK2/hi6aUN+6v/RmFnsPTaRkIr82JwIoyihoEF3SS
	 Lvt+n44O/yAjrYuljvG4b/F4spjuFjwTu1qI0gVpdnxpMTrIL9r5URDieweyJ4EnOurWi
	 yi5EsA55iLeyF2Pb7PdRdnkQ7LcNbNaL2pxKhKu49psbFUvPTM9sbZZLEpebBFsyQERaO
	 DQNIk/Q0IBEK8ZMWfejJVkV9OOAWORISowdjKUX2c9fmSEG10JiWpyXuxA5FlYjOrbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152438;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=fwV5QOt1IcWvcMWkZAl0jgPNzQfumeUqZNlni94xdSo=;
	b=tUp/ksnBrzM7I8vUqTcf3yujrwEmkkI7+kDRyEnMEgnj7pvT6Wg5bUU4oG/EYQtYUg+D
	 3myQtpEYeXUwtsfbrGGiyxuc2Xic+4MZ2JHrxeB89vEd4rRKVLOu2XeCZI31AWavHZWaA
	 IzJcKTU4aYa73Iv7QipfRMfVPjt5hUBlV30Abk7HsQJ/7nXKXYCHIJx0qAGUoymbQ8pzu
	 fslcGZzk+qu82czNn/nsjB1yno2icKJa3ACeybAyJ4JIMqyx4bkh8GFZFHDS+TSgAj1iD
	 SI8lM+33DCeDLeEFoJVg7akYT1+P5Rwrrqb1LvsHPNxBgrPndYpfBnvrYCL0fHdZjKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CcTcSrUy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39EC6606A327
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 09:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CcTcSrUy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5380C1F00936;
	Sun, 13 Dec 2026 09:00:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797152437;
	bh=fwV5QOt1IcWvcMWkZAl0jgPNzQfumeUqZNlni94xdSo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CcTcSrUyNb6Sz9pzvu8P3Pw+pNDmNGASc8PtUUs31nR/+mdUtaqCn30JbLlq8K9Mk
	 Fw3FohM0fbgyBdaAdiq7rOWeh5kFg57gPlejMaEamS77nMj1dBISX9/PM/cEdECgRT
	 /MtOmNJkypw/jpG0r8qiSsTSjsHn5d28G+6bzHAyIrSd7U8QlrOu2E+NvRsEPj6voL
	 gx8kmYpmpOWn92Ux6RFjVinit/5bINjYiVOXAoghMs5qvRCG2FHp8RXACsrTz9ViaD
	 /4v6qEkVmUE9oL8TbdMsNsILN3QVZ9P6eHk2Z9guf5XRZXLeXsUqbByYJk8835+KFD
	 gR2Ty5mrN7o7A==
Subject: Re: [PATCH net-next] net: validate interface names before requesting
 modules in dev_load()
From: netdev-bot+sashiko@kernel.org
To: ryosuke@ikotaslabs.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org
Date: Sun, 13 Dec 2026 09:00:36 +0000
Message-ID: <179715243683.3136.10765515966135469420@kernel.org>
In-Reply-To: <179706591595.3321089.17649596030946817700.dev-load@ikotaslabs.com>
References: <179706591595.3321089.17649596030946817700.dev-load@ikotaslabs.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The fix only closes part of the problem it targets.
- [Low] dev_load()'s kernel-doc (net/core/dev_ioctl.c) says: "If a
  network interface is not present and the process has suitable…

--

net: validate interface names before requesting modules in dev_load()

This patch makes dev_load() call dev_valid_name() after a lookup miss.
Names that fail the check no longer trigger either request_module()
call. For valid names, the alias lookup and the fallback order stay the
same.

> diff --git a/net/core/dev_ioctl.c b/net/core/dev_ioctl.c
> index f6029f60c1dc9..e604215077fdc 100644
> --- a/net/core/dev_ioctl.c
> +++ b/net/core/dev_ioctl.c
> @@ -663,7 +663,7 @@ void dev_load(struct net *net, const char *name)
>  	dev = dev_get_by_name_rcu(net, name);
>  	rcu_read_unlock();
>  
> -	no_module = !dev;
> +	no_module = !dev && dev_valid_name(name);

[Severity: Medium]
Does this fully close the path case described in the commit message? The
commit message says:

  "A path cannot be a valid interface name."

dev_valid_name() only rejects these names:

- empty names
- names of IFNAMSIZ characters or more
- "." and ".."
- names containing '/', ':' or whitespace

net/core/dev.c:dev_valid_name() {
    ...
	if (!strcmp(name, ".") || !strcmp(name, ".."))
		return false;

	while (*name) {
		if (*name == '/' || *name == ':' || isspace(*name))
			return false;
    ...
}

A relative file name with a kmod extension, such as "x.ko", "a.ko.xz",
"a.ko.gz" or "a.ko.zst", still passes. Both request_module() calls in
dev_load() would still be made with it:

	request_module("%s", name);         -> modprobe -q -- x.ko
	request_module("netdev-%s", name);  -> modprobe -q -- netdev-x.ko

call_modprobe() in kernel/module/kmod.c passes the string unchanged:

	argv[0] = modprobe_path;
	argv[1] = "-q";
	argv[2] = "--";
	argv[3] = module_name;

My understanding of kmod is that modprobe treats an argument as a file
path when stat() succeeds on it, it is a regular file, and the name ends
in a kmod extension. It does not need a '/'. I could not confirm this
part from the kernel tree.

If that is right, the name is resolved against the helper's working
directory. call_usermodehelper_exec_async() in kernel/umh.c does not
chdir before kernel_execve(), so the directory is inherited and is
normally '/'.

If /x.ko or /netdev-x.ko exists, would modprobe load it as a file
instead of resolving the name as a module or alias?

Userspace can reach this through dev_ioctl() with ifr_name, for example
SIOCGIFINDEX, SIOCGIFFLAGS or SIOCGIFHWADDR. devinet_ioctl(),
wext_ioctl_dispatch() and ieee802154_dev_ioctl() also call dev_load().

The caller needs CAP_NET_ADMIN or CAP_SYS_MODULE, and a matching regular
file has to exist. So the realistic case is a privileged daemon that
passes an interface name chosen by someone else.

Should dev_load() also reject names that end in a kmod module extension?
Or should it stop passing the bare, unprefixed name to modprobe?

[Severity: Low]
This isn't a bug, but the kernel-doc above dev_load() still says:

 *	If a network interface is not present and the process has suitable
 *	privileges this function loads the module. If module loading is not
 *	available in this kernel then it becomes a nop.

After this change, a privileged caller with a missing interface also
gets no module request when dev_valid_name() fails. Could the kernel-doc
mention this condition and the reason for it?

>  	if (no_module && capable(CAP_NET_ADMIN))
>  		no_module = request_module("netdev-%s", name);
>  	if (no_module && capable(CAP_SYS_MODULE))

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179706591595.3321089.17649596030946817700.dev-load%40ikotaslabs.com
